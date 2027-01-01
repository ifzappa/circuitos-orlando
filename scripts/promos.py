#!/usr/bin/env python3
"""Junta los RSS de promociones en un JSON: solo título, enlace, fecha y fuente.
Uso: python3 scripts/promos.py SALIDA.json [ANTERIOR.json]

Antes de sumar una fuente, revisar sus condiciones y su robots.txt. Revisadas el 1/1/2027 y descartadas:
Promociones Aéreas, Exprime Viajes, Travelzoo y HolidayPirates (prohíben republicar) e Info Viajera (su robots.txt bloquea el RSS)."""
import html, json, re, sys, urllib.request
import xml.etree.ElementTree as ET
from datetime import datetime, timedelta, timezone
from email.utils import parsedate_to_datetime
from urllib.parse import urlsplit

FUENTES = {  # clave: (RSS, dominio de los enlaces)
    'vp': ('https://www.viajerospiratas.es/feed', 'viajerospiratas.es'),
    'tp': ('https://www.travelpirates.com/feed', 'travelpirates.com'),
    'fd': ('https://www.theflightdeal.com/feed/', 'theflightdeal.com'),
}
DIAS, POR_FUENTE, TOPE = 14, 40, 5_000_000


def leer(clave, xml, ahora):
    dominio, L = FUENTES[clave][1], []
    if b'<!DOCTYPE' in xml[:2000] or b'<!ENTITY' in xml:
        raise ValueError('XML con entidades')
    for i in ET.fromstring(xml).iter('item'):
        t = re.sub(r'\s+', ' ', re.sub(r'<[^>]*>', '', html.unescape(i.findtext('title') or ''))).strip()[:160]
        u = (i.findtext('link') or '').strip()
        try:
            p = urlsplit(u)
            f = parsedate_to_datetime(i.findtext('pubDate') or '')
            f = f if f.tzinfo else f.replace(tzinfo=timezone.utc)
        except (ValueError, TypeError):
            continue
        h = p.hostname or ''
        if not t or p.scheme != 'https' or len(u) > 500 or not (h == dominio or h.endswith('.' + dominio)):
            continue
        if ahora - timedelta(days=DIAS) <= f <= ahora + timedelta(days=1):
            L.append({'t': t, 'u': u, 'd': f.astimezone(timezone.utc).strftime('%Y-%m-%d'), 's': clave})
    return L[:POR_FUENTE]


def main():
    ahora, L, bien = datetime.now(timezone.utc), [], 0
    try:
        with open(sys.argv[2], encoding='utf8') as a:
            previas = json.load(a)['L']
    except (IndexError, OSError, ValueError, KeyError):
        previas = []
    minimo = (ahora - timedelta(days=DIAS)).strftime('%Y-%m-%d')
    for c, (rss, _) in FUENTES.items():
        try:
            q = urllib.request.Request(rss, headers={'User-Agent': 'Baquiano-RSS/1.0', 'Accept': 'application/rss+xml, application/xml'})
            with urllib.request.urlopen(q, timeout=20) as r:
                nuevas = leer(c, r.read(TOPE), ahora)
            bien += 1
        except Exception as e:  # una fuente caída no frena a las demás: se conservan sus promociones recientes
            print(f'{c}: {type(e).__name__}: {e}', file=sys.stderr)
            nuevas = [x for x in previas if x['s'] == c and x['d'] >= minimo]
        print(c, len(nuevas))
        L += nuevas
    if not bien:
        sys.exit('No respondió ninguna fuente')
    L.sort(key=lambda x: x['d'], reverse=True)
    with open(sys.argv[1], 'w', encoding='utf8') as a:
        json.dump({'v': 1, 'f': ahora.strftime('%Y-%m-%dT%H:%MZ'), 'L': L}, a, ensure_ascii=False, separators=(',', ':'))


main()
