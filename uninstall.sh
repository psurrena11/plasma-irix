#!/usr/bin/env bash
set -euo pipefail

DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

echo "Removing SGI IRIX KDE Plasma 6 theme files from: $DATA_HOME"

rm -f \
  "$DATA_HOME/color-schemes/IRIXIndigoMagic.colors" \
  "$DATA_HOME/color-schemes/IRIXIndigoMagicClassic.colors" \
  "$DATA_HOME/color-schemes/IRIXGothamDark.colors" \
  "$DATA_HOME/konsole/IRIX-Winterm.colorscheme"

rm -rf \
  "$DATA_HOME/aurorae/themes/IRIX-4Dwm" \
  "$DATA_HOME/aurorae/themes/IRIX-4Dwm-Dark" \
  "$DATA_HOME/plasma/desktoptheme/IRIX-IndigoMagic" \
  "$DATA_HOME/plasma/desktoptheme/IRIX-GothamDark" \
  "$DATA_HOME/plasma/look-and-feel/org.sgi.irix.indigomagic" \
  "$DATA_HOME/plasma/look-and-feel/org.sgi.irix.gothamdark" \
  "$DATA_HOME/wallpapers/IRIX-IndigoBlue" \
  "$DATA_HOME/wallpapers/IRIX-IndigoGrid" \
  "$DATA_HOME/wallpapers/IRIX-GraniteRose" \
  "$DATA_HOME/icons/IRIX-RedCursor"

echo "Uninstall complete."
