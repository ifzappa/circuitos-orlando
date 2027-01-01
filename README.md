<div align="center">

<img src="branding/icon.svg" alt="Ícono de Circuitos Orlando" width="94" />

# Circuitos Orlando

Planificador en español para los parques de Disney World y Universal en Orlando.<br/>
Elige actividades, míralas en el mapa y ordénalas en un circuito a pie, con esperas en vivo.

**[Abrir en el navegador](https://ifzappa.github.io/circuitos-orlando/)** · **[Descargar para Windows o Linux](https://github.com/ifzappa/circuitos-orlando/releases/latest)**

<img src="docs/captura.png" alt="Mapa de Magic Kingdom con un circuito de cinco actividades" width="860" />

</div>

Al abrirla pregunta si viajas a Disney o Universal en Orlando. Con *No*, queda como una app para cualquier viaje: itinerario, notas, equipaje, documentos y rutas.

## Instalar

**En el celular:** abre la [página](https://ifzappa.github.io/circuitos-orlando/) y toca ⋯ → *Instalar*. En iPhone: Safari → Compartir → *Agregar a inicio*. Después se abre también sin internet, con los últimos datos guardados.

| Sistema | Archivo | Cómo se instala |
|---|---|---|
| Windows 10 / 11 (64 bits) | `circuitos-orlando-VERSION-windows-x64.exe` | Doble clic |
| Ubuntu, Omarchy / Arch y similares | `circuitos-orlando-VERSION-linux-x64.sh` | `bash circuitos-orlando-VERSION-linux-x64.sh` |

- Se abre en una ventana propia de Edge, Chrome o Chromium. Si no hay ninguno, usa el navegador predeterminado.
- Si Windows muestra «Windows protegió su PC», es porque el instalador no está firmado: *Más información → Ejecutar de todas formas*.
- Para desinstalar: *Aplicaciones instaladas* en Windows, o `circuitos-orlando desinstalar` en Linux.

## Datos

- Tus circuitos se guardan solo en tu navegador. La versión web y la instalada no los comparten. Para pasarlos de un lado a otro: ⋯ → *Exportar* e *Importar*.
- **Documentos de viaje:** las fotos y los PDF se guardan solo en el dispositivo (IndexedDB), sin cifrar y sin enviarse a ningún servidor. No van en el archivo exportado.
- Las esperas en vivo y los horarios de los parques vienen de [ThemeParks.wiki](https://themeparks.wiki) y necesitan internet. Sin conexión se ven los últimos datos guardados en la app.
- **Avisos:** los cierres tempranos salen de los horarios publicados y el clima, del [Servicio Meteorológico de EE. UU.](https://www.weather.gov). Las obras y el teleférico son una lista escrita a mano (`CIERRES` en `index.html`, con su fecha de revisión en `REV`).
- **Hora de salida:** son promedios estimados. Los viajes en auto se calcularon con [OSRM](https://project-osrm.org) más un 30 % por tránsito; los del transporte de los hoteles, con guías de viaje.
- Baños, lockers y primeros auxilios: OpenStreetMap. Los lockers de Universal están ubicados junto a su juego, de forma aproximada.
- Agua: bebederos de OpenStreetMap y, en Universal, mostradores que dan agua con hielo. Fotos: selección de guías (entre ellas, la del blog oficial de Universal), con ubicación aproximada.
- **Rutas:** solo se guardan enlaces de Google Maps, Apple Maps y Waze. Sí van en el archivo exportado.
- **Riesgo de no llegar (Mi circuito):** es una estimación. Parte de la espera promedio de cada juego en 2026 y del nivel de gente por mes y día de la semana, de [Queue-Times.com](https://queue-times.com); suma la caminata, la duración aproximada y la pausa para comer. Si el día es hoy, usa las esperas en vivo. Amarillo: no llegan si hay un 35 % más de fila.
- **Disney Springs:** locales de ThemeParks.wiki y OpenStreetMap, revisados el 1 de enero de 2027.
- **Notas y Llevo:** se guardan en el navegador, sin contraseña, y van en el archivo exportado.
- **Itinerario:** planilla de días por horas para cualquier viaje. Se guarda en el navegador y va en el archivo exportado.
- Fotos ilustrativas con licencia libre, casi todas de Wikimedia Commons: [autores y licencias](img/CREDITOS.md).
- Mapas: © colaboradores de [OpenStreetMap](https://www.openstreetmap.org/copyright).

## Apoyar

[Cafecito](https://cafecito.app/iezappa) (Argentina) · [Patreon](https://www.patreon.com/cw/iezappa) (resto del mundo)

Proyecto personal, sin relación con Disney ni Universal.

## Armar los instaladores

`bash scripts/build-installers.sh` (necesita NSIS, ImageMagick y `rsvg-convert`). La versión sale de `VERSION`. Al publicar una versión, sube `VERSION` y agrega su entrada al principio de `NOVEDADES` en `index.html`: con eso la app avisa que hay una actualización y muestra los cambios.
GitHub Pages publica `index.html` desde la rama `main`.
