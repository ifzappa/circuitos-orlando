#!/usr/bin/env bash
# Instalador de Circuitos Orlando para Linux (Ubuntu, Omarchy/Arch y similares). No usa sudo.
# Uso: bash circuitos-orlando-VERSION-linux-x64.sh [--sin-abrir]
# Los circuitos los guarda el navegador: actualizar o desinstalar no los toca.
set -euo pipefail

falla() { echo "Circuitos Orlando: $*" >&2; exit 1; }
[ "$(id -u)" -ne 0 ] || falla "ejecútalo con tu usuario, sin sudo."
[ "$(uname -s)" = "Linux" ] || falla "este instalador es para Linux."

share="${XDG_DATA_HOME:-$HOME/.local/share}"
programa="$share/circuitos-orlando"
bin="$HOME/.local/bin"
iconos="$share/icons/hicolor/512x512/apps"
marca="# Lanzador de Circuitos Orlando (generado por el instalador)"
if [ -e "$bin/circuitos-orlando" ] && ! grep -qF "$marca" "$bin/circuitos-orlando"; then
  falla "ya existe otro programa en $bin/circuitos-orlando. No se modificó nada."
fi

echo "Instalando Circuitos Orlando…"
mkdir -p "$programa" "$bin" "$share/applications" "$iconos"
rm -rf "$programa/img"
linea="$(awk '/^__PAQUETE__$/ { print NR + 1; exit }' "$0")"
tail -n "+$linea" "$0" | tar -xz -C "$programa"
cp "$programa/icon-512.png" "$iconos/circuitos-orlando.png"

cat > "$bin/circuitos-orlando" <<LANZADOR
#!/usr/bin/env bash
$marca
# Uso: circuitos-orlando [abrir|desinstalar]
set -euo pipefail
programa="$programa"
if [ "\${1:-abrir}" = "desinstalar" ]; then
  rm -rf "\$programa/img"
  rm -f "\$programa/index.html" "\$programa/icon-512.png" "$share/applications/circuitos-orlando.desktop" "$iconos/circuitos-orlando.png" "$bin/circuitos-orlando"
  rmdir "\$programa" 2>/dev/null || true
  echo "Circuitos Orlando desinstalado."
  exit 0
fi
url="file://\$(printf '%s' "\$programa/index.html" | sed 's/%/%25/g; s/ /%20/g; s/#/%23/g')"
for n in chromium chromium-browser google-chrome-stable google-chrome brave brave-browser microsoft-edge-stable microsoft-edge; do
  if command -v "\$n" >/dev/null; then
    setsid -f "\$n" "--app=\$url" >/dev/null 2>&1
    exit 0
  fi
done
exec xdg-open "\$programa/index.html"
LANZADOR
chmod 755 "$bin/circuitos-orlando"

cat > "$share/applications/circuitos-orlando.desktop" <<ESCRITORIO
[Desktop Entry]
Type=Application
Name=Circuitos Orlando
Comment=Arma tu recorrido por los parques de Disney y Universal
Exec="$bin/circuitos-orlando"
Icon=circuitos-orlando
Terminal=false
Categories=Utility;
ESCRITORIO
command -v update-desktop-database >/dev/null && update-desktop-database -q "$share/applications" || true

echo "Listo. Abre Circuitos Orlando desde el menú de aplicaciones o con: $bin/circuitos-orlando"
[ "${1:-}" = "--sin-abrir" ] || "$bin/circuitos-orlando"
exit 0
__PAQUETE__
