#!/usr/bin/env bash
# Instalador de Baquiano para Linux (Ubuntu, Omarchy/Arch y similares). No usa sudo.
# Uso: bash baquiano-VERSION-linux-x64.sh [--sin-abrir]
# Los datos los guarda el navegador: actualizar o desinstalar no los toca.
set -euo pipefail

falla() { echo "Baquiano: $*" >&2; exit 1; }
[ "$(id -u)" -ne 0 ] || falla "ejecútalo con tu usuario, sin sudo."
[ "$(uname -s)" = "Linux" ] || falla "este instalador es para Linux."

share="${XDG_DATA_HOME:-$HOME/.local/share}"
programa="$share/baquiano"
bin="$HOME/.local/bin"
iconos="$share/icons/hicolor/512x512/apps"
marca="# Lanzador de Baquiano (generado por el instalador)"
if [ -e "$bin/baquiano" ] && ! grep -qF "$marca" "$bin/baquiano"; then
  falla "ya existe otro programa en $bin/baquiano. No se modificó nada."
fi

echo "Instalando Baquiano…"
mkdir -p "$programa" "$bin" "$share/applications" "$iconos"
rm -rf "$programa/img" "$programa/fonts"
linea="$(awk '/^__PAQUETE__$/ { print NR + 1; exit }' "$0")"
tail -n "+$linea" "$0" | tar -xz -C "$programa"
cp "$programa/icon-512.png" "$iconos/baquiano.png"

cat > "$bin/baquiano" <<LANZADOR
#!/usr/bin/env bash
$marca
# Uso: baquiano [abrir|desinstalar]
set -euo pipefail
programa="$programa"
if [ "\${1:-abrir}" = "desinstalar" ]; then
  rm -rf "\$programa/img" "\$programa/fonts"
  rm -f "\$programa/index.html" "\$programa/icon-512.png" "$share/applications/baquiano.desktop" "$iconos/baquiano.png" "$bin/baquiano"
  rmdir "\$programa" 2>/dev/null || true
  echo "Baquiano desinstalado."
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
chmod 755 "$bin/baquiano"

cat > "$share/applications/baquiano.desktop" <<ESCRITORIO
[Desktop Entry]
Type=Application
Name=Baquiano
Comment=Planificador de viajes
Exec="$bin/baquiano"
Icon=baquiano
Terminal=false
Categories=Utility;
ESCRITORIO
command -v update-desktop-database >/dev/null && update-desktop-database -q "$share/applications" || true

echo "Listo. Abre Baquiano desde el menú de aplicaciones o con: $bin/baquiano"
[ "${1:-}" = "--sin-abrir" ] || "$bin/baquiano"
exit 0
__PAQUETE__
