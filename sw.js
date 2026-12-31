// Permite abrir la app sin internet. La página se pide primero a la red, así las novedades llegan solas.
// Otras apps comparten este mismo dominio: solo se tocan las memorias que empiezan con PRE.
const PRE = 'circuitos-orlando-', APP = PRE + 'app-1', FOTOS = PRE + 'fotos-1', LETRAS = PRE + 'letras-1';
const BASE = ['./', 'manifest.webmanifest', 'pwa/icon-192.png', 'pwa/icon-512.png'];

self.addEventListener('install', e => e.waitUntil(
  caches.open(APP).then(c => c.addAll(BASE.map(u => new Request(u, { cache: 'reload' })))).then(() => self.skipWaiting())));

self.addEventListener('activate', e => e.waitUntil((async () => {
  for (const k of await caches.keys()) if (k.startsWith(PRE) && ![APP, FOTOS, LETRAS].includes(k)) await caches.delete(k);
  await self.clients.claim();
})()));

const pagina = async (e) => {
  const c = await caches.open(APP), guardada = await c.match('./');
  const red = fetch('./', { cache: 'no-cache' }).then(async r => { if (r.ok) await c.put('./', r.clone()); return r; });
  e.waitUntil(red.catch(() => {}));
  if (!guardada) return red;
  // Con mala señal no se espera más de 4 segundos.
  const espera = new Promise(ok => setTimeout(ok, 4000, guardada));
  return Promise.race([red.then(r => r.ok ? r : guardada, () => guardada), espera]);
};
const guardado = async (req, nombre) => {
  const c = await caches.open(nombre), g = await c.match(req);
  if (g) return g;
  const r = await fetch(req);
  if (r.ok || r.type === 'opaque') await c.put(req, r.clone());
  return r;
};

self.addEventListener('fetch', e => {
  const u = new URL(e.request.url), aqui = new URL('./', self.location).href;
  if (e.request.method !== 'GET') return;
  if (/^fonts\.(googleapis|gstatic)\.com$/.test(u.hostname)) return e.respondWith(guardado(e.request, LETRAS));
  if (!u.href.startsWith(aqui)) return; // esperas, horarios y clima: siempre de la red
  const p = u.href.slice(aqui.length).split(/[?#]/)[0];
  if (e.request.mode === 'navigate' && (p === '' || p === 'index.html')) return e.respondWith(pagina(e));
  if (/^img\/.+\.webp$/.test(p)) return e.respondWith(guardado(e.request, FOTOS));
  if (p === 'manifest.webmanifest' || p.startsWith('pwa/')) return e.respondWith(guardado(e.request, APP));
});

// La página manda la lista de fotos para tenerlas también sin internet.
self.addEventListener('message', e => {
  if (!Array.isArray(e.data?.fotos)) return;
  e.waitUntil((async () => {
    const c = await caches.open(FOTOS), hay = new Set((await c.keys()).map(r => r.url));
    const faltan = e.data.fotos.filter(f => /^img\/\w+\.webp$/.test(f)).map(f => new URL(f, self.location).href).filter(f => !hay.has(f));
    const uno = async () => { for (let f; f = faltan.pop();) try { const r = await fetch(f); if (r.ok) await c.put(f, r); } catch { return; } };
    await Promise.all([uno(), uno(), uno(), uno()]);
    // Letras: la primera visita las carga antes de que este archivo empiece a trabajar.
    if (/^https:\/\/fonts\.googleapis\.com\//.test(e.data.letras)) try {
      const l = await caches.open(LETRAS);
      if (!await l.match(e.data.letras)) {
        const r = await fetch(e.data.letras), css = await r.clone().text();
        const urls = [...css.matchAll(/\/\* latin \*\/[^}]*?url\((https:\/\/fonts\.gstatic\.com\/[^)]+)\)/g)].map(m => m[1]);
        await Promise.all([...new Set(urls)].map(async u => { const f = await fetch(u); if (f.ok) await l.put(u, f); }));
        if (r.ok) await l.put(e.data.letras, r);
      }
    } catch {}
  })());
});
