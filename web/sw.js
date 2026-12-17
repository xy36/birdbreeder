'use strict';

// Keeps the web app startable offline. Every same-origin GET is answered
// from the network first and copied into the cache; only when the network
// fails does the copy answer. The data itself lives in the browser's
// database (OPFS) and IndexedDB, not here.

const CACHE = 'birdbreeder-app';

// The update check must reach the network or fail; a copy would hide a
// new deployment.
const NEVER = ['/version.json'];

const scopeRoot = () => new URL('./', self.registration.scope).href;

const cacheable = (url) =>
  url.origin === self.location.origin &&
  !NEVER.some((path) => url.pathname.endsWith(path));

// One entry per file: queries (cache busters) are dropped, and every page
// of the app shares the copy of index.html stored under the scope root.
const keyFor = (url, navigate) =>
  navigate ? scopeRoot() : url.origin + url.pathname;

self.addEventListener('install', () => self.skipWaiting());

self.addEventListener('activate', (event) => {
  event.waitUntil(self.clients.claim());
});

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET' || request.headers.has('range')) return;
  const url = new URL(request.url);
  if (!cacheable(url)) return;
  event.respondWith(networkFirst(request, keyFor(url, request.mode === 'navigate')));
});

async function networkFirst(request, key) {
  try {
    const response = await fetch(request);
    if (response.ok && response.type === 'basic') {
      const copy = response.clone();
      caches.open(CACHE).then((cache) => cache.put(key, copy));
    }
    return response;
  } catch (error) {
    const cached = await caches.match(key);
    if (!cached) throw error;
    // A navigation must not be answered with a redirected response.
    return cached.redirected
      ? new Response(await cached.blob(), {
          status: cached.status,
          headers: cached.headers,
        })
      : cached;
  }
}

// The page reports the files it loaded before this worker controlled it.
self.addEventListener('message', (event) => {
  if (event.data?.type === 'cache' && Array.isArray(event.data.urls)) {
    event.waitUntil(copyMissing(event.data.urls));
  }
});

async function copyMissing(urls) {
  const cache = await caches.open(CACHE);
  for (const href of urls) {
    const url = new URL(href);
    if (!cacheable(url)) continue;
    // Paths without a file name are pages of the app, all index.html.
    const isDocument = !url.pathname.split('/').pop().includes('.');
    const key = keyFor(url, isDocument);
    if (await cache.match(key)) continue;
    try {
      const response = await fetch(isDocument ? scopeRoot() : url.origin + url.pathname);
      if (response.ok) await cache.put(key, response);
    } catch (_) {
      // Offline or gone: the next load copies it.
    }
  }
}
