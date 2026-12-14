#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

APPLY_THEME=""
for arg in "$@"; do
  case "$arg" in
    --apply)
      APPLY_THEME="org.sgi.irix.indigomagic"
      ;;
    --apply-dark)
      APPLY_THEME="org.sgi.irix.gothamdark"
      ;;
    -h|--help)
      echo "Usage: ./install.sh [--apply | --apply-dark]"
      echo ""
      echo "Installs the SGI IRIX Indigo Magic KDE Plasma 6 theme suite into $DATA_HOME."
      echo "  --apply       Install and immediately apply 'IRIX Indigo Magic' Global Theme"
      echo "  --apply-dark  Install and immediately apply 'IRIX Gotham Dark' Global Theme"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

echo "Installing SGI IRIX KDE Plasma 6 theme suite into: $DATA_HOME"

mkdir -p \
  "$DATA_HOME/color-schemes" \
  "$DATA_HOME/aurorae/themes" \
  "$DATA_HOME/plasma/desktoptheme" \
  "$DATA_HOME/plasma/look-and-feel" \
  "$DATA_HOME/wallpapers" \
  "$DATA_HOME/icons" \
  "$DATA_HOME/konsole"

cp -v "$SCRIPT_DIR"/color-schemes/*.colors "$DATA_HOME/color-schemes/"
cp -r "$SCRIPT_DIR"/aurorae/IRIX-4Dwm "$DATA_HOME/aurorae/themes/"
cp -r "$SCRIPT_DIR"/aurorae/IRIX-4Dwm-Dark "$DATA_HOME/aurorae/themes/"
cp -r "$SCRIPT_DIR"/plasma/desktoptheme/IRIX-IndigoMagic "$DATA_HOME/plasma/desktoptheme/"
cp -r "$SCRIPT_DIR"/plasma/desktoptheme/IRIX-GothamDark "$DATA_HOME/plasma/desktoptheme/"
cp -r "$SCRIPT_DIR"/plasma/look-and-feel/org.sgi.irix.indigomagic "$DATA_HOME/plasma/look-and-feel/"
cp -r "$SCRIPT_DIR"/plasma/look-and-feel/org.sgi.irix.gothamdark "$DATA_HOME/plasma/look-and-feel/"
cp -r "$SCRIPT_DIR"/wallpapers/IRIX-IndigoBlue "$DATA_HOME/wallpapers/"
cp -r "$SCRIPT_DIR"/wallpapers/IRIX-IndigoGrid "$DATA_HOME/wallpapers/"
cp -r "$SCRIPT_DIR"/wallpapers/IRIX-GraniteRose "$DATA_HOME/wallpapers/"
cp -r "$SCRIPT_DIR"/cursors/IRIX-RedCursor "$DATA_HOME/icons/"
cp -v "$SCRIPT_DIR"/konsole/IRIX-Winterm.colorscheme "$DATA_HOME/konsole/"

echo ""
echo "Installation complete."

if [[ -n "$APPLY_THEME" ]]; then
  if command -v plasma-apply-lookandfeel >/dev/null 2>&1; then
    echo "Applying Global Theme: $APPLY_THEME"
    plasma-apply-lookandfeel -a "$APPLY_THEME"
  else
    echo "Note: plasma-apply-lookandfeel not found. Select the theme in System Settings -> Colors & Themes -> Global Theme."
  fi
else
  echo "To apply the theme:"
  echo "  Option 1: Open System Settings -> Colors & Themes -> Global Theme -> 'IRIX Indigo Magic' (or 'IRIX Gotham Dark')."
  echo "  Option 2: Run './install.sh --apply' or './install.sh --apply-dark'."
  echo ""
  echo "Optional authentic IRIX tweaks in System Settings:"
  echo "  - Fonts -> Window title: set to Bold Italic (e.g. Liberation Sans / DejaVu Sans Bold Oblique)."
  echo "  - Window Decorations -> Titlebar Buttons: place 'Application Menu' on the left, and 'Minimize / Maximize / Close' on the right."
  echo "  - Application Style: select 'Fusion' for crisp, classic workstation widgets."
fi
