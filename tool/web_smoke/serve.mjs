// Serves the web build with the headers from its _headers file, like
// Cloudflare Pages does, so the test runs under the real security policy.
import { existsSync, readFileSync, statSync } from 'node:fs';
import { createServer } from 'node:http';
import { extname, join, sep } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = fileURLToPath(new URL('../../build/web', import.meta.url));

const types = {
  '.css': 'text/css',
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript',
  '.json': 'application/json',
  '.mjs': 'text/javascript',
  '.otf': 'font/otf',
  '.png': 'image/png',
  '.ttf': 'font/ttf',
  '.wasm': 'application/wasm',
};

/** The policy names the hosted server only; tests use a local one. */
const allowServer = (value) => process.env.SUPABASE_URL
  ? value.replace("connect-src 'self'",
    `connect-src 'self' ${process.env.SUPABASE_URL}`)
  : value;

/** `_headers`: a path per block, its headers indented below. */
const rules = [];
for (const line of readFileSync(join(root, '_headers'), 'utf8').split('\n')) {
  if (!line.trim() || line.startsWith('#')) continue;
  if (!line.startsWith(' ')) {
    rules.push({ path: line.trim(), headers: [] });
  } else {
    const [, name, value] = /^\s*([^:]+):\s*(.*)$/.exec(line);
    // Plain http on localhost must not be upgraded.
    if (name !== 'Strict-Transport-Security') {
      rules.at(-1).headers.push([name, allowServer(value)]);
    }
  }
}

function answer(request, response) {
  const path = decodeURIComponent(new URL(request.url, 'http://x').pathname);
  for (const rule of rules) {
    if (rule.path !== '/*' && rule.path !== path) continue;
    for (const [name, value] of rule.headers) response.setHeader(name, value);
  }
  let file = join(root, path);
  if (!file.startsWith(root + sep)) {
    response.writeHead(403).end();
    return;
  }
  // Paths of the app's own router get the app, like on Cloudflare Pages.
  if (!existsSync(file) || statSync(file).isDirectory()) {
    file = join(root, 'index.html');
  }
  response.setHeader(
    'Content-Type',
    types[extname(file)] ?? 'application/octet-stream',
  );
  response.end(readFileSync(file));
}

/** Starts the server on a free port. */
export async function serve() {
  let deployed;
  const server = createServer((request, response) => {
    if (deployed && request.url.startsWith('/version.json')) {
      response.setHeader('Content-Type', types['.json']);
      response.end(JSON.stringify(deployed));
      return;
    }
    answer(request, response);
  });
  await new Promise((done) => server.listen(0, 'localhost', done));
  return {
    url: `http://localhost:${server.address().port}`,
    /** Announces another version, as a new deployment does. */
    deploy(version) {
      const current = readFileSync(join(root, 'version.json'), 'utf8');
      deployed = { ...JSON.parse(current), version };
    },
    async stop() {
      const closed = new Promise((done) => server.close(done));
      server.closeAllConnections();
      await closed;
    },
  };
}
