// Serves the web build with the headers from its _headers file, like
// Cloudflare Pages does, so the test runs under the real security policy.
//
//   node serve.mjs <build folder> <port>
import { existsSync, readFileSync, statSync } from 'node:fs';
import { createServer } from 'node:http';
import { extname, join, resolve, sep } from 'node:path';

const [folder, port] = process.argv.slice(2);
const root = resolve(folder);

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
      rules.at(-1).headers.push([name, value]);
    }
  }
}

createServer((request, response) => {
  const path = decodeURIComponent(new URL(request.url, 'http://x').pathname);
  for (const rule of rules) {
    if (rule.path !== '/*' && rule.path !== path) continue;
    for (const [name, value] of rule.headers) response.setHeader(name, value);
  }
  let file = join(root, path);
  if (!file.startsWith(root + sep) && file !== root) {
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
}).listen(Number(port));
