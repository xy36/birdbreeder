// Copies every file of every Storage bucket to a folder, or back.
//
//   node storage.mjs export <folder>   writes <folder>/<bucket>/<path>
//   node storage.mjs import <folder>   uploads them again, replacing files
//
// Needs SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY (Node 20 or newer).
import { mkdir, readdir, readFile, writeFile } from 'node:fs/promises';
import { dirname, join, relative, sep } from 'node:path';

const [mode, folder] = process.argv.slice(2);
const url = process.env.SUPABASE_URL?.replace(/\/$/, '');
const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
if (!['export', 'import'].includes(mode) || !folder || !url || !key) {
  console.error('usage: SUPABASE_URL=… SUPABASE_SERVICE_ROLE_KEY=… ' +
    'node storage.mjs export|import <folder>');
  process.exit(2);
}
const auth = { apikey: key, Authorization: `Bearer ${key}` };

async function call(path, init = {}) {
  const response = await fetch(`${url}/storage/v1${path}`, {
    ...init,
    headers: { ...auth, ...init.headers },
  });
  if (!response.ok) {
    throw new Error(`${init.method ?? 'GET'} ${path}: ${response.status} ` +
      (await response.text()).slice(0, 200));
  }
  return response;
}

const encode = (path) => path.split('/').map(encodeURIComponent).join('/');

/** Every file path in [bucket] below [prefix]; folders have no id. */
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
      if (entry.id === null) files.push(...await list(bucket, path));
      else files.push(path);
    }
    if (page.length < 1000) return files;
  }
}

async function exportAll() {
  const buckets = await (await call('/bucket')).json();
  let count = 0;
  for (const { id } of buckets) {
    for (const path of await list(id)) {
      const target = join(folder, id, ...path.split('/'));
      await mkdir(dirname(target), { recursive: true });
      const body = await call(`/object/${id}/${encode(path)}`);
      await writeFile(target, Buffer.from(await body.arrayBuffer()));
      count++;
    }
  }
  console.log(`exported ${count} files from ${buckets.length} buckets`);
}

async function* walk(dir) {
  for (const entry of await readdir(dir, { withFileTypes: true })) {
    const path = join(dir, entry.name);
    if (entry.isDirectory()) yield* walk(path);
    else yield path;
  }
}

const types = { jpg: 'image/jpeg', jpeg: 'image/jpeg', png: 'image/png',
  zip: 'application/zip', json: 'application/json' };

async function importAll() {
  let count = 0;
  for await (const file of walk(folder)) {
    const [bucket, ...parts] = relative(folder, file).split(sep);
    const type = types[file.split('.').pop().toLowerCase()] ??
      'application/octet-stream';
    await call(`/object/${bucket}/${encode(parts.join('/'))}`, {
      method: 'POST',
      headers: { 'Content-Type': type, 'x-upsert': 'true' },
      body: await readFile(file),
    });
    count++;
  }
  console.log(`imported ${count} files`);
}

await (mode === 'export' ? exportAll() : importAll());
