<div align="center">

<img src="branding/icon.svg" alt="Ícono de Circuitos Orlando" width="94" />

# Circuitos Orlando

Planificador en español para los parques de Disney World y Universal en Orlando.<br/>
Elige actividades, míralas en el mapa y ordénalas en un circuito a pie, con esperas en vivo.

**[Abrir en el navegador](https://ifzappa.github.io/circuitos-orlando/)** · **[Descargar para Windows o Linux](https://github.com/ifzappa/circuitos-orlando/releases/latest)**

<img src="docs/captura.png" alt="Mapa de Magic Kingdom con un circuito de cinco actividades" width="860" />

</div>

## Instalar

| Sistema | Archivo | Cómo se instala |
|---|---|---|
| Windows 10 / 11 (64 bits) | `circuitos-orlando-VERSION-windows-x64.exe` | Doble clic |
| Ubuntu, Omarchy / Arch y similares | `circuitos-orlando-VERSION-linux-x64.sh` | `bash circuitos-orlando-VERSION-linux-x64.sh` |

- Se abre en una ventana propia de Edge, Chrome o Chromium. Si no hay ninguno, usa el navegador predeterminado.
- Si Windows muestra «Windows protegió su PC», es porque el instalador no está firmado: *Más información → Ejecutar de todas formas*.
- Para desinstalar: *Aplicaciones instaladas* en Windows, o `circuitos-orlando desinstalar` en Linux.

## Datos

- Tus circuitos se guardan solo en tu navegador. La versión web y la instalada no los comparten.
- Las esperas en vivo vienen de [ThemeParks.wiki](https://themeparks.wiki) y necesitan internet. Sin conexión se ven los últimos datos guardados en la app.
- Fotos ilustrativas con licencia libre, casi todas de Wikimedia Commons: [autores y licencias](img/CREDITOS.md).
- Mapas: © colaboradores de [OpenStreetMap](https://www.openstreetmap.org/copyright).

Proyecto personal, sin relación con Disney ni Universal.

## Armar los instaladores

`bash scripts/build-installers.sh` (necesita NSIS, ImageMagick y `rsvg-convert`). La versión sale de `VERSION`.
GitHub Pages publica `index.html` desde la rama `main`.
