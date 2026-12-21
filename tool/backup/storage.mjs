// Backs up the files of every Supabase Storage bucket, each one only once.
//
//   node storage.mjs backup <target> <manifest>    stores new files in S3
//   node storage.mjs prune <target>                drops files no backup needs
//   node storage.mjs restore <manifest> <identity> uploads them to Supabase
//
// A file lies at <target>/files/<bucket>/<path>.<version>.age, encrypted on
// its own. The version is Storage's ETag, so a replaced file is stored again
// next to the old one. A manifest lists the files that belong to one backup.
//
// Needs SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY (not for prune),
// BACKUP_BUCKET, BACKUP_S3_ENDPOINT and the AWS_* credentials, the AWS CLI,
// age, and RECIPIENTS for a backup (Node 20 or newer).
import { execFile } from 'node:child_process';
import { mkdir, mkdtemp, readFile, rm, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { promisify } from 'node:util';

const run = promisify(execFile);
const batchSize = 200;
const parallel = 8;

function env(name) {
  const value = process.env[name];
  if (!value) throw new Error(`set ${name}`);
  return value;
}

/** Calls the Storage API; `null` for a file that is gone. */
async function call(path, init = {}) {
  const key = env('SUPABASE_SERVICE_ROLE_KEY');
  const url = env('SUPABASE_URL').replace(/\/$/, '');
  const response = await fetch(`${url}/storage/v1${path}`, {
    ...init,
    headers: { apikey: key, Authorization: `Bearer ${key}`, ...init.headers },
  });
  if (response.ok) return response;
  const text = (await response.text()).slice(0, 200);
  const gone = response.status === 404 || /"statusCode":\s*"404"/.test(text);
  if (gone && !init.method) return null;
  throw new Error(`${init.method ?? 'GET'} ${path}: ${response.status} ${text}`);
}

async function aws(...args) {
  const { stdout } = await run('aws',
    [...args, '--endpoint-url', env('BACKUP_S3_ENDPOINT')],
    { maxBuffer: 1 << 30 });
  return stdout;
}

/** Every key below [prefix] in the backup bucket. */
async function stored(prefix) {
  const out = await aws('s3api', 'list-objects-v2', '--bucket',
    env('BACKUP_BUCKET'), '--prefix', prefix, '--query', 'Contents[].Key',
    '--output', 'json');
  return JSON.parse(out || 'null') ?? [];
}

async function inParallel(items, action) {
  const queue = [...items];
  await Promise.all(Array.from({ length: parallel }, async () => {
    while (queue.length > 0) await action(queue.shift());
  }));
}

/** Runs [action] on slices of [items], each with a folder of its own. */
async function inBatches(items, action) {
  for (let start = 0; start < items.length; start += batchSize) {
    const folder = await mkdtemp(join(tmpdir(), 'backup-files-'));
    try {
      await action(items.slice(start, start + batchSize), folder);
    } finally {
      await rm(folder, { recursive: true, force: true });
    }
  }
}

async function save(path, bytes) {
  await mkdir(dirname(path), { recursive: true });
  await writeFile(path, bytes);
}

const encode = (path) => path.split('/').map(encodeURIComponent).join('/');

/** Every file in [bucket] below [prefix]; folders have no id. */
async function list(bucket, prefix = '') {
  const files = [];
  for (let offset = 0; ; offset += 1000) {
    const page = await (await call(`/object/list/${bucket}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ prefix, limit: 1000, offset }),
    })).json();
    for (const entry of page) {
      const path = prefix ? `${prefix}/${entry.name}` : entry.name;
      if (entry.id === null) {
        files.push(...await list(bucket, path));
      } else {
        const version = (entry.metadata?.eTag ?? entry.updated_at)
          .replace(/[^0-9A-Za-z-]/g, '');
        files.push({ bucket, path, version, type: entry.metadata?.mimetype });
      }
    }
    if (page.length < 1000) return files;
  }
}

async function backup(target, manifest) {
  const prefix = `${target}/files/`;
  const buckets = await (await call('/bucket')).json();
  const files = [];
  for (const { id } of buckets) files.push(...await list(id));
  for (const file of files) {
    file.key = `${prefix}${file.bucket}/${file.path}.${file.version}.age`;
  }
  const known = new Set(await stored(prefix));
  const gone = new Set();
  const fresh = files.filter(({ key }) => !known.has(key));
  await inBatches(fresh, async (batch, folder) => {
    await inParallel(batch, async (file) => {
      const body = await call(`/object/${file.bucket}/${encode(file.path)}`);
      if (body === null) return gone.add(file);
      const plain = join(folder, 'plain', file.key);
      const sealed = join(folder, 'sealed', file.key.slice(prefix.length));
      await save(plain, Buffer.from(await body.arrayBuffer()));
      await mkdir(dirname(sealed), { recursive: true });
      await run('age', ['-R', env('RECIPIENTS'), '-o', sealed, plain]);
    });
    if (batch.every((file) => gone.has(file))) return;
    await aws('s3', 'cp', '--recursive', '--only-show-errors',
      join(folder, 'sealed'), `s3://${env('BACKUP_BUCKET')}/${prefix}`);
  });
  const kept = files.filter((file) => !gone.has(file));
  await writeFile(manifest, kept.map((file) => JSON.stringify(file) + '\n')
    .join(''));
  console.log(`${kept.length} files, ${fresh.length - gone.size} new.`);
}

const parse = (text) => text.split('\n').filter(Boolean).map((line) => JSON.parse(line));

/** Removes stored files that no kept backup's manifest lists. */
async function prune(target) {
  const bucket = env('BACKUP_BUCKET');
  const all = await stored(`${target}/`);
  const archives = all.filter((key) => key.endsWith('.tar.gz.age') &&
    !key.startsWith(`${target}/files/`));
  if (archives.length === 0) throw new Error('no backup found, nothing pruned');
  const needed = new Set();
  for (const archive of archives) {
    // A missing manifest throws here, before anything is deleted.
    const name = archive.slice(target.length + 1, -'.tar.gz.age'.length);
    const text = await aws('s3', 'cp',
      `s3://${bucket}/${target}/manifests/${name}.jsonl`, '-');
    for (const { key } of parse(text)) needed.add(key);
  }
  const unused = all.filter((key) =>
    key.startsWith(`${target}/files/`) && !needed.has(key));
  await inParallel(unused, (key) =>
    aws('s3', 'rm', '--only-show-errors', `s3://${bucket}/${key}`));
  console.log(`${unused.length} files no backup needs removed.`);
}

async function restore(manifest, identity) {
  const files = parse(await readFile(manifest, 'utf8'));
  await inBatches(files, async (batch, folder) => {
    await inParallel(batch, async (file) => {
      const sealed = join(folder, 'sealed', file.key);
      const plain = join(folder, 'plain', file.key);
      await mkdir(dirname(sealed), { recursive: true });
      await mkdir(dirname(plain), { recursive: true });
      await aws('s3', 'cp', '--only-show-errors',
        `s3://${env('BACKUP_BUCKET')}/${file.key}`, sealed);
      await run('age', ['-d', '-i', identity, '-o', plain, sealed]);
      await call(`/object/${file.bucket}/${encode(file.path)}`, {
        method: 'POST',
        headers: {
          'Content-Type': file.type ?? 'application/octet-stream',
          'x-upsert': 'true',
        },
        body: await readFile(plain),
      });
    });
  });
  console.log(`${files.length} files restored.`);
}

const [mode, ...args] = process.argv.slice(2);
const modes = { backup: [backup, 2], prune: [prune, 1], restore: [restore, 2] };
const [action, count] = modes[mode] ?? [];
if (!action || args.length !== count) {
  console.error('usage: node storage.mjs backup <target> <manifest>' +
    ' | prune <target> | restore <manifest> <identity>');
  process.exit(2);
}
await action(...args);
