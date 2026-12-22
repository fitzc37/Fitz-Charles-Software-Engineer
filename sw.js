// Retire the service worker installed by the original portfolio.
// Fresh visits do not register a service worker.
self.addEventListener('install', () => {
  self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  event.waitUntil((async () => {
    await Promise.all([
      caches.delete('fc-v1-static'),
      caches.delete('fc-v1-runtime')
    ]);
    await self.clients.claim();
    await self.registration.unregister();
  })());
});
