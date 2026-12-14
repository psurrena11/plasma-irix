# SGI IRIX Interactive Desktop Research Notes

This document summarizes the visual research, color sampling, and layout analysis performed on Silicon Graphics (SGI) IRIX 6.2 and IRIX 6.5 (Indigo Magic Desktop and 4Dwm) to build the KDE Plasma 6 theme suite in this repository.

## 1. Historical Overview

- **Operating System:** SGI IRIX (specifically IRIX 5.3, 6.2, and 6.5, shipped on MIPS workstations such as Indy, Indigo2, O2, Octane, and Onyx).
- **Desktop Environment:** Indigo Magic Desktop (later branded IRIX Interactive Desktop / IID), built on top of X11 and a heavily refined SGI fork of OSF/Motif (`SGI_DYNAMIC` color allocation).
- **Window Manager:** `4Dwm`, a custom SGI extension of `mwm` featuring thick 3D chiseled frames, corner resize notch lines, bold italic titlebar typography, and distinctive geometric titlebar buttons.
- **Core UI Landmarks:**
  - **Toolchest:** Persistent top-left vertical (or horizontal) cascading menu stack with crisp 1px black borders, raised gray plates, bold italic labels, and miniature 3D submenu icons.
  - **Desks Overview:** Live graphical virtual desktop pager showing mini window thumbnails on numbered desks plus a "Global" sticky desk.
  - **Icon Catalog and Directory View:** Tabbed application launcher and file manager with iconic isometric SGI vector icons (`ftr` / IconSmith), a dusty-rose pathname input field, teal directory pane, blue shelf pane, and ridged scrollbars.
  - **Minimized Icons:** Minimized apps sit on the desktop in chiseled square gray boxes with an inset frame and a bottom title plate.
  - **SGI Red Pointer:** A sharp crimson arrow cursor outlined in crisp white (and subtle black contour).

## 2. Exact Pixel-Sampled Color Palette (IRIX 6.5 `IndigoMagic`)

All values below were sampled directly from lossless 1024x768 PNG captures of IRIX 6.5 running the default `IndigoMagic` color scheme (`research/screenshots/toasty_irix_*.png` and `wikimedia_irix_desktop_1024x768.png`).

| UI Role | Hex | RGB | Notes |
| --- | --- | --- | --- |
| Solid Desktop Backdrop | `#4c719e` | `76, 113, 158` | Classic SGI Indigo Magic steel blue |
| Active 4Dwm Frame & Titlebar | `#a59f80` | `165, 159, 128` | Warm khaki-olive active chrome |
| Active 4Dwm Highlight Bevel | `#dad7ca` | `218, 215, 202` | Top and left 3D bevel highlight |
| Active 4Dwm Shadow Bevel | `#5b5746` | `91, 87, 70` | Bottom and right 3D bevel shadow |
| Inactive 4Dwm Frame & Titlebar | `#808080` | `128, 128, 128` | Neutral slate gray unfocused chrome |
| Inactive 4Dwm Highlight Bevel | `#c6c6c6` | `198, 198, 198` | Top and left bevel on inactive frame |
| Inactive 4Dwm Shadow Bevel | `#424242` | `66, 66, 66` | Bottom and right bevel on inactive frame |
| Window Client Background | `#c1c1c1` | `193, 193, 193` | Neutral Motif light-medium gray |
| Client Highlight Bevel | `#ececec` | `236, 236, 236` | Raised widget top/left highlight |
| Client Shadow Bevel | `#707070` | `112, 112, 112` | Raised widget bottom/right shadow |
| Push Button / Listbox Fill | `#999999` | `153, 153, 153` | Standard recessed listbox and button face |
| Editable Text Input Tint | `#b98e8e` | `185, 142, 142` | Signature IndigoMagic dusty rose input fill |
| Directory Pane Teal | `#729c9c` | `114, 156, 156` | File manager main icon canvas |
| Shelf Pane Blue | `#5680ab` | `86, 128, 171` | File manager shelf / Icon Catalog canvas |
| Preview Pane Charcoal | `#5f5f5f` | `95, 95, 95` | Dark image preview panel |
| SGI Checkmark Red | `#dd1111` | `221, 17, 17` | Iconic red checkmark inside sunken checkbox |
| SGI Radio Diamond Blue | `#2a58c8` | `42, 88, 200` | Iconic blue diamond radio indicator |
| Outer Frame / Hairline Rule | `#000000` | `0, 0, 0` | Crisp 1px black outlining around frames and controls |

## 3. Measured 4Dwm Window Geometry

Measured from `research/screenshots/toasty_irix_fileman.png` (active resizable window):

- **Outer Border Rule:** `1px` solid `#000000`
- **Outer Beveled Resize Frame:** `7px` thick on left, right, bottom, and top above the titlebar (`1px` highlight, `3px` base fill, `1px` shadow, `1px` fill, `1px` inner rule), with mitered corner resize notches inset `24px` from each corner.
- **Titlebar Band:** `24px` tall (`2px` top highlight bevel, `19px` fill, `2px` bottom shadow bevel, `1px` bottom black hairline).
- **Total Top Decoration Height:** `32px` (unmaximized), `24px` (maximized).
- **Title Typography:** Left-aligned Bold Italic sans-serif (Helvetica / Nimbus Sans / Liberation Sans), black (`#000000`).
- **Titlebar Buttons:**
  - **Window Menu (left):** Raised square containing a wide horizontal 3D bar.
  - **Minimize (right):** Raised square containing a small centered 3D dot/square.
  - **Maximize (far right):** Raised square containing a large hollow 3D square.
  - **Close (Plasma practical addition):** Raised square in matching 4Dwm bevels with a crisp geometric 3D cross so KDE users have a native close button in the exact SGI visual language.

## 4. Collected Reference Media

### Screenshots (`research/screenshots/`)
- **ToastyTech IRIX 6.5 GUI Gallery** (`toasty_irix_*.png`, `toasty_irixdeskset1-4.png`, `toasty_irixcontrol.png`, `toasty_irixgraphics*.png`, `toasty_irixsgihelp.png`, `toasty_irixsoftman.png`): 13 lossless 1024x768 captures of Toolchest, Directory View, Window/Desktop/Sound/Mouse/Keyboard Settings, Color Scheme Browser, Background Setting, International Control Panel, Graphics utilities, and Software Manager.
- **Wikimedia Commons** (`wikimedia_irix_desktop_1024x768.png`, `wikimedia_irix_iconcatalog.png`, `wikimedia_irix_insight.png`, `wikimedia_irix_logo.png`): Authentic captures of Desks Overview, Audio Panel, Netscape SGI Welcome Screen, Icon Catalog MediaTools, and IRIS InSight.

### Video & Extracted Keyframes (`research/videos/` & `research/video_frames/`)
- `sgi_irix_6_2_system_tour_1996.mp4` ([YouTube source](https://www.youtube.com/watch?v=sg8fiA9TrRk)): 13-minute 720p recording of the official 1996 SGI IRIX 6.2 interactive System Tour (demonstrating Indigo Magic Toolchest, Icon Catalog, Live Desks, Directory View, Granite Rose desktop pattern, and the SGI red pointer cursor in motion). Excluded from git via `.gitignore` to keep repository clones lightweight.
- Keyframes saved in `research/video_frames/` (`frame_01m30s.png`, `frame_04m00s.png`, `frame_07m30s.png`, `frame_10m30s.png`).
