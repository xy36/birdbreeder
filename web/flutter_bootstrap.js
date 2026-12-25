{{flutter_js}}
{{flutter_build_config}}

// No serviceWorkerSettings: Flutter's own worker is deprecated and only
// unregisters itself. The app registers sw.js below instead.
_flutter.loader.load();

// The loading screen of index.html gives way to the app's first frame.
window.addEventListener('flutter-first-frame', () =>
  document.getElementById('splash')?.remove(),
);

// Offline start: sw.js keeps a copy of every file of the app this page
// loaded. It answers from the network first, so a new deployment arrives as
// before, and falls back to the copy only while the network is down.
if ('serviceWorker' in navigator) {
  (async () => {
    try {
      await navigator.serviceWorker.register('sw.js');
      const ready = await navigator.serviceWorker.ready;
      // Files this page fetched before the worker took over are copied too,
      // so the very first visit already works offline.
      const send = (urls) =>
        ready.active?.postMessage({ type: 'cache', urls });
      send([
        location.href,
        ...performance.getEntriesByType('resource').map((e) => e.name),
      ]);
      new PerformanceObserver((list) =>
        send(list.getEntries().map((e) => e.name)),
      ).observe({ type: 'resource' });
    } catch (error) {
      console.warn('Service worker registration failed:', error);
    }
  })();
}

// Chrome and Edge offer the installation once, often before the app runs.
// Kept here, the entry on the account page can open it later.
window.addEventListener('beforeinstallprompt', (event) => {
  event.preventDefault();
  window.birdbreederInstallPrompt = event;
  window.dispatchEvent(new Event('birdbreeder-install-prompt'));
});
