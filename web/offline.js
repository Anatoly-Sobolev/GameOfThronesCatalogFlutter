const cacheName = 'got-flutter-v1-' + self.registration.scope;
const entry = new URL('index.html', self.registration.scope).href;

self.addEventListener('install', event => {
  event.waitUntil((async () => {
    const cache = await caches.open(cacheName);
    await cache.addAll([entry]);
    await self.skipWaiting();
  })());
});

self.addEventListener('activate', event => {
  event.waitUntil(self.clients.claim());
});

self.addEventListener('fetch', event => {
  const request = event.request;
  if (request.method !== 'GET' || !request.url.startsWith(self.registration.scope)) return;

  event.respondWith((async () => {
    const cache = await caches.open(cacheName);
    const key = request.mode === 'navigate' ? entry : request;
    let response;
    try {
      response = await fetch(request);
    } catch (error) {
      const saved = await cache.match(key);
      if (saved) return saved;
      throw error;
    }
    if (response.status === 200) {
      try {
        await cache.put(key, response.clone());
      } catch {
        // The current response is still usable if the origin's storage is full.
      }
    }
    return response;
  })());
});
