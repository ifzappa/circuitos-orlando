#!/usr/bin/env bash
# Genera dist/circuitos-orlando-<versión>-{windows-x64.exe,linux-x64.sh} y SHA256SUMS.txt.
# Uso: bash scripts/build-installers.sh · Necesita ImageMagick, rsvg-convert y NSIS (`makensis`, o su ruta en MAKENSIS).
set -euo pipefail
cd "$(dirname "$0")/.."
version="$(cat VERSION)"
grep -A1 '^const NOVEDADES=' index.html | grep -qF "['$version'," || { echo "La primera entrada de NOVEDADES en index.html no es la $version" >&2; exit 1; }
nsis="${MAKENSIS:-makensis}"
command -v "$nsis" >/dev/null || { echo "Falta NSIS (Ubuntu: sudo apt install nsis · Arch/Omarchy: yay -S nsis)" >&2; exit 1; }
work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT
mkdir -p dist "$work/app"
base="dist/circuitos-orlando-$version"
cp -r index.html img "$work/app/"
rsvg-convert -w 512 -h 512 branding/icon.svg -o "$work/app/icon-512.png"
for t in 16 24 32 48 64 256; do rsvg-convert -w $t -h $t branding/icon.svg -o "$work/$t.png"; done
magick "$work"/{16,24,32,48,64,256}.png "$work/app.ico"

tar -czf "$work/p.tgz" --owner=0 --group=0 -C "$work/app" index.html icon-512.png img
cat scripts/instalador/linux.sh "$work/p.tgz" > "$base-linux-x64.sh"
chmod 755 "$base-linux-x64.sh"

arma() { "$nsis" -V2 -WX -INPUTCHARSET UTF8 "-DSALIDA=$1" "-DICONO=$work/app.ico" "-DVERSION=$version" "-DORIGEN=$work/app" "$PWD/scripts/instalador/$2"; }
arma "$work/app/Circuitos Orlando.exe" lanzador.nsi
arma "$PWD/$base-windows-x64.exe" windows.nsi
(cd dist && sha256sum "circuitos-orlando-$version"-* > SHA256SUMS.txt)
ls -l dist
