# plasma-irix

A complete SGI IRIX **Indigo Magic Desktop** and **4Dwm** theme suite for **KDE Plasma 6**.

Every color, border width, bevel step, and button glyph in this repository was measured and pixel-sampled directly from lossless screenshots of real Silicon Graphics IRIX 6.5 workstations and reference footage from SGI's 1996 IRIX 6.2 System Tour.

![IRIX Indigo Magic Preview](previews/irix_indigo_magic_preview.png)

*IRIX Indigo Magic (light, default): warm khaki-olive 4Dwm active frames (`#a59f80`), neutral Motif chrome (`#c1c1c1`), SGI steel-blue backdrop (`#4c719e`), and the crimson red pointer cursor.*

![IRIX Gotham Dark Preview](previews/irix_gotham_dark_preview.png)

*IRIX Gotham Dark: dark workstation variant inspired by SGI Gotham/Onyx schemes, with deep slate chrome (`#2e343d`), steel-blue active frames (`#4c719e`), and teal highlights (`#729c9c`).*

---

## Quick Start

### Requirements
- **KDE Plasma 6** (built and validated against Plasma 6 KPackage and `kdecoration3` Aurorae v2 conventions)
- Standard user data directory (`~/.local/share` or `$XDG_DATA_HOME`)

### Install

```bash
git clone https://github.com/psurrena11/plasma-irix.git
cd plasma-irix
./install.sh
```

Or install and activate a Global Theme immediately from the command line:

```bash
# Classic SGI IRIX 6.5 Indigo Magic (light)
./install.sh --apply

# Dark SGI Gotham workstation variant
./install.sh --apply-dark
```

You can also pick individual components in **System Settings -> Colors & Themes** (Global Theme, Colors, Plasma Style, Window Decorations, Cursors, Splash Screen) after running `./install.sh`.

### Uninstall

```bash
./uninstall.sh
```

This removes all files copied into `$XDG_DATA_HOME` (`~/.local/share`) without touching your Plasma configuration.

---

## Included Components

| Component | Package / Files | Description |
| --- | --- | --- |
| **Global Themes** | `org.sgi.irix.indigomagic`, `org.sgi.irix.gothamdark` | One-click Plasma 6 Look and Feel packages wiring together colors, desktop style, 4Dwm window frames, wallpaper, red cursor, and custom boot splash. |
| **Color Schemes** | `IRIXIndigoMagic.colors`, `IRIXIndigoMagicClassic.colors`, `IRIXGothamDark.colors` | Balanced daily-driver Indigo Magic, strict IRIX 6.5 classic views (teal panes, dusty-rose accents, black selection), and Gotham Dark. |
| **4Dwm Window Decorations** | `aurorae/IRIX-4Dwm`, `aurorae/IRIX-4Dwm-Dark` | Aurorae SVG decorations replicating 4Dwm's 8px beveled outer resize frame, 24px titlebar band, crisp 1px black borders, and geometric titlebar buttons. |
| **Plasma 6 Desktop Styles** | `IRIX-IndigoMagic`, `IRIX-GothamDark` | Solid, non-translucent Motif-beveled `.svgz` panels, Toolchest-style popups, taskbar items, buttons, sunken text inputs, ridged scrollbars, etched dividers, and SGI's red checkmark + blue diamond radio indicators. |
| **Boot Splash Screens** | Bundled inside both Global Themes (`Splash.qml`) | Classic 4Dwm startup dialog featuring an isometric geometric cube emblem and a sunken segmented progress bar. |
| **Wallpapers** | `IRIX-IndigoBlue`, `IRIX-IndigoGrid`, `IRIX-GraniteRose` | Authentic solid SGI steel-blue (`#4c719e` + dark variant), a 4K OpenGL perspective grid & wireframe cube wallpaper, and a 1996 IRIX 6.2 speckled rose-granite homage. |
| **Cursor Theme** | `cursors/IRIX-RedCursor` | Multi-size (24, 32, 48px) X11 XCursor binaries for SGI's crimson red arrow pointer with white and black border (`left_ptr`, `xterm`, `pointer`, `crosshair`, `fleur`). |
| **Konsole Scheme** | `konsole/IRIX-Winterm.colorscheme` | SGI `winterm` / `xwsh` inspired terminal palette for Konsole. |

### Included Wallpapers

![IRIX Indigo Cube Grid Wallpaper](wallpapers/IRIX-IndigoGrid/contents/images/3840x2160.png)

*`IRIX-IndigoGrid` (3840x2160), included alongside the solid `IRIX-IndigoBlue` backdrop and the speckled `IRIX-GraniteRose` pattern.*

---

## Authentic IRIX 6.5 Color Palette & 4Dwm Geometry

All core Indigo Magic values were sampled directly from lossless 1024x768 captures in [`research/screenshots/`](research/screenshots/) and documented in [`research/IRIX_RESEARCH.md`](research/IRIX_RESEARCH.md).

| UI Element | Hex | RGB | Role |
| --- | --- | --- | --- |
| Desktop Backdrop | `#4c719e` | `76, 113, 158` | Solid Indigo Magic steel-blue workspace |
| Active 4Dwm Frame / Titlebar | `#a59f80` | `165, 159, 128` | Focused window border and titlebar fill |
| Active Highlight / Shadow Bevel | `#dad7ca` / `#5b5746` | `218,215,202` / `91,87,70` | 3D chiseled bevels on focused windows |
| Inactive 4Dwm Frame / Titlebar | `#808080` | `128, 128, 128` | Unfocused window chrome |
| Inactive Highlight / Shadow Bevel | `#c6c6c6` / `#424242` | `198,198,198` / `66,66,66` | 3D chiseled bevels on unfocused windows |
| Window Client Chrome | `#c1c1c1` | `193, 193, 193` | Main Motif window and panel surface |
| Button / Listbox Face | `#999999` | `153, 153, 153` | Recessed list boxes and raised controls |
| Editable Input Field | `#b98e8e` | `185, 142, 142` | Classic IndigoMagic dusty-rose text field |
| Directory Pane Teal | `#729c9c` | `114, 156, 156` | File manager icon canvas |
| Shelf / Icon Catalog Blue | `#5680ab` | `86, 128, 171` | File manager shelf and Icon Catalog canvas |
| Checkmark Red / Radio Blue | `#dd1111` / `#2a58c8` | `221,17,17` / `42,88,200` | SGI red checkmark and blue diamond radio |

**Measured 4Dwm Frame Metrics:**
- **Outer resize border:** `8px` on left, right, bottom, and above the titlebar (`1px` black rule + beveled fill + `1px` inner rule).
- **Titlebar band:** `24px` tall (`32px` total top decoration when unmaximized, `24px` when maximized).
- **Titlebar buttons:** Flush `23x23px` cells separated by `1px` black rules: flat horizontal 3D bar (Window Menu), tiny centered 3D square dot (Minimize), large hollow 3D square (Maximize), plus a matching geometric 3D cross (Close) for practical daily use in Plasma.

---

## Making Plasma Feel Like Real IRIX

Applying the Global Theme handles most of the look automatically. For a closer match to a real SGI workstation, adjust these optional settings in **System Settings**:

1. **Bold Italic Window Titles:** Go to *Text & Fonts -> Fonts* and set **Window title** to a Bold Italic sans-serif font (for example, `Liberation Sans Bold Italic` or `DejaVu Sans Bold Oblique`, 10pt).
2. **Qt Widget Style:** In *Colors & Themes -> Application Style*, select **Fusion**. Fusion renders crisp 3D beveled controls and works cleanly with the IRIX color schemes.
3. **Titlebar Button Order:** In *Colors & Themes -> Window Decorations -> Configure Titlebar Buttons*, place **Application Menu** (or Window Menu) on the left and **Minimize / Maximize / Close** on the right.
4. **Top-Left Toolchest Panel (Optional):** Add a narrow vertical Plasma panel pinned to the top-left corner with a compact Application Menu and favorite launchers to echo SGI's Toolchest.
5. **Desks Overview:** Add the **Pager** widget to your panel (or desktop) with 2 to 4 virtual desktops to mirror IRIX's *Desks Overview*.
6. **Konsole Winterm Profile:** In Konsole, open *Settings -> Edit Current Profile -> Appearance* and pick **SGI IRIX Winterm**.

---

## Repository Structure

```text
plasma-irix/
├── install.sh                       # Local installer into ~/.local/share (with --apply / --apply-dark)
├── uninstall.sh                     # Clean uninstaller
├── aurorae/
│   ├── IRIX-4Dwm/                   # Light 4Dwm Aurorae SVG window decoration
│   └── IRIX-4Dwm-Dark/              # Dark 4Dwm Aurorae SVG window decoration
├── color-schemes/
│   ├── IRIXIndigoMagic.colors       # Default Indigo Magic color scheme
│   ├── IRIXIndigoMagicClassic.colors# Strict classic teal/rose views variant
│   └── IRIXGothamDark.colors        # Dark SGI Gotham variant
├── cursors/
│   └── IRIX-RedCursor/              # Multi-size SGI crimson red pointer XCursor theme
├── konsole/
│   └── IRIX-Winterm.colorscheme     # SGI Winterm Konsole color scheme
├── plasma/
│   ├── desktoptheme/
│   │   ├── IRIX-IndigoMagic/        # Light Plasma 6 desktop style (.svgz widgets & dialogs)
│   │   └── IRIX-GothamDark/         # Dark Plasma 6 desktop style
│   └── look-and-feel/
│       ├── org.sgi.irix.indigomagic/# Light Plasma 6 Global Theme + Boot Splash
│       └── org.sgi.irix.gothamdark/ # Dark Plasma 6 Global Theme + Boot Splash
├── wallpapers/
│   ├── IRIX-IndigoBlue/             # Solid #4c719e steel blue + dark variant
│   ├── IRIX-IndigoGrid/             # 4K steel-blue OpenGL grid & cube wallpaper
│   └── IRIX-GraniteRose/            # 1996 IRIX 6.2 speckled granite-rose pattern
├── previews/                        # Rendered desktop preview images
└── research/
    ├── IRIX_RESEARCH.md             # Detailed palette table, 4Dwm metrics, and notes
    ├── screenshots/                 # 17 lossless reference screenshots of IRIX 6.5
    └── video_frames/                # Keyframes from the 1996 SGI IRIX 6.2 System Tour
```

---

## Research Archive & References

This theme was built from primary visual references collected in [`research/`](research/IRIX_RESEARCH.md):

- **ToastyTech GUI Gallery (IRIX 6.5):** Lossless 1024x768 captures of Toolchest, Directory View, Color Scheme Browser, Background Setting, Window/Desktop/Sound/Keyboard/Mouse Settings, and Control Panels (`research/screenshots/toasty_*.png`).
- **Wikimedia Commons:** Lossless captures of Desks Overview, Audio Panel, Netscape SGI Welcome Screen, Icon Catalog MediaTools, and IRIS InSight (`research/screenshots/wikimedia_*.png`).
- **1996 SGI IRIX 6.2 System Tour (Video Reference):** [Silicon Graphics - Irix 6.2 - System Tour (1996) on YouTube](https://www.youtube.com/watch?v=sg8fiA9TrRk). Keyframes used for color and cursor analysis are stored in [`research/video_frames/`](research/video_frames/) (the full MP4 file is excluded from git via `.gitignore` to keep clones small).

| Authentic IRIX 6.5 Toolchest | Authentic IRIX 6.5 Directory View |
| --- | --- |
| ![IRIX 6.5 Toolchest](research/screenshots/toasty_irix_toolchest.png) | ![IRIX 6.5 Directory View](research/screenshots/toasty_irix_fileman.png) |

---

## License & Notice

All original theme assets, SVGs, QML splash screens, wallpapers, cursors, and scripts in this repository are released under the **GPL-3.0-or-later** license.

IRIX, Indigo Magic, 4Dwm, and Silicon Graphics (SGI) are historical trademarks of Silicon Graphics, Inc. / Hewlett Packard Enterprise. This project is an independent tribute and is not affiliated with or endorsed by SGI or HPE.
