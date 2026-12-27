# OSCam WebIf Templates

A collection of modern, responsive WebInterface templates for **OSCam** (including OSCam-emu builds). Each theme is a complete drop-in replacement for the standard OSCam WebIf look and feel, built around the same HTML/CSS/JS template system OSCam already uses.

## Themes

| Theme | Style | Palette |
|-------|-------|---------|
| **nice** | Modern dark theme — deep navy glass panels, blue/cyan gradient accents | `#0b1220` background, `#3b82f6` primary |
| **ember** | Warm dark theme — brown/charcoal surfaces with amber glow | `#1a1612` background, `#f59e0b` primary |
| **frost** | Light glass theme — soft slate/white surfaces, crisp blue accents | `#f1f5f9` background, `#2563eb` primary |
| **amoled** | Pure-black AMOLED theme — true black surfaces with monochrome accents | `#000000` background, `#ffffff` primary |

All four themes share the same feature set and layout, and differ only in their design tokens (colours, shadows, glows). Switching theme means switching folder.

## Features

- **Redesigned header** — 3-column CSS grid: real inline OSCam logo (left), centred OSCam version title (centre), live clock + receiver name chip (right). Collapses gracefully on small screens.
- **Live system dashboard** in the footer — CPU load, memory usage, ECM OK / NOK / timeout counters, connected readers and users, and OSCam uptime, refreshed automatically from `oscamapi.json?part=status` (no page reload).
- **Information spec sheet** — replaces the old footer info list with an aligned key/value sheet (Time, System, Build) using dotted leaders.
- **Status pills** — connection states (`CARDOK`, `CONNECTED`, `ERROR`, `OFF`, `INIT`, etc.) are rendered as coloured pills in readers/users/status tables.
- **Empty-state rows** — tables without data show a friendly "no entries" row.
- **12-hour clock** — header clock and `#curtime` formatted as `hh:mm AM/PM`; receiver name is extracted cleanly from `##UPTIMETXT##`.
- **Live log colouring** — severity colouring and framing for the Live Log page.
- **Full OSCam compatibility layer** — live log box, config tables, sorting, colour picker, graph, dropdowns, script output, file editor and warning panels are all styled to match the theme.
- **CSS sort carets** — stock sorting GIFs are replaced with pure-CSS carets.
- **Responsive data tables** — compacted at narrower widths so the full Readers/Users column grid fits a ~1600px desktop and scrolls cleanly on smaller screens.
- **Cache buster** — `NICE_REV` + per-session token prevents stale `site.css` / `oscam.js` on builds (like oscam-emu) with an empty `##CS_SVN_VERSION##`.

## Repository structure

```
.
├── amoled/                  # Pure-black AMOLED theme
│   ├── CLIENTHEADLINEBIT.tpl
│   ├── CSS.tpl
│   ├── FOOTER.tpl
│   ├── HEADERSHORT.tpl
│   ├── JSCRIPT.tpl
│   └── info.txt
├── ember/                   # Warm dark / amber theme
│   └── ... (same files)
├── frost/                   # Light glass / blue theme
│   └── ... (same files)
├── nice/                    # Navy dark / blue theme
│   └── ... (same files)
└── README.md
```

### Template files

| File | Purpose |
|------|---------|
| `HEADERSHORT.tpl` | Page `<head>`, critical inline CSS, cache-busted `site.css` / `oscam.js` loading, and the injected site header. |
| `CSS.tpl` | Complete stylesheet (served as `site.css`). Starts with the theme's design tokens, contains the OSCAM compatibility layer and the final polish pass. |
| `JSCRIPT.tpl` | Served as `oscam.js`. Contains OSCam's original JavaScript **plus** the appended theme enhancements (dashboard polling, status pills, clock, empty states, live log colouring). |
| `FOOTER.tpl` | Footer: live system dashboard, key/value info sheet, and TOP link. |
| `CLIENTHEADLINEBIT.tpl` | Extra action buttons in the status page headline (Show/Hide Idle, Refresh, Console). |
| `info.txt` | Theme notes, file list and maintenance instructions for each template. Read this before editing a theme. |

## Installation

1. Locate your OSCam configuration directory (for example `/etc/oscam`, `/var/tuxbox/config/oscam` or the directory set as `httptpl` in `oscam.conf`).
2. Copy the theme folder you want (for example `nice`) into the directory configured as `httptpl`:

   ```ini
   [webif]
   httptpl = /etc/oscam/webif
   ```

   Result: `/etc/oscam/webif/nice/CSS.tpl`, `/etc/oscam/webif/nice/HEADERSHORT.tpl`, etc.

3. Restart OSCam (or reload the WebIf). In the WebIf, the template appears in the template selector (or set `httpcss` / template options according to your OSCam version).
4. If the page looks unchanged, hard-refresh the browser (or clear cache). Each theme already includes a cache buster, but the browser may still hold the old `site.css` once.

> You can install several themes at once; each lives in its own subfolder.

## Customisation

- **Theme colours:** every theme begins `CSS.tpl` with a `:root` block of design tokens (`--bg`, `--panel`, `--primary`, `--green`, etc.). Change those values to create your own variant.
- **After editing `CSS.tpl` or `JSCRIPT.tpl`:** bump `NICE_REV` at the top of `HEADERSHORT.tpl` (for example `'nice24'` → `'nice25'`). This ensures browsers fetch the new files immediately.
- **Editing `JSCRIPT.tpl`:** never remove OSCam's original JavaScript — only append. The appended theme block **must** start with `;` because OSCam's original file ends with `var Base64={...}` without a semicolon. Without it, the whole `oscam.js` fails to parse (no live log, no polling, no sorting).
- **Editing `CSS.tpl`:** it replaces OSCam's embedded stylesheet, so keep the "OSCAM COMPATIBILITY LAYER" block intact. If a rule must override the inline critical CSS in `HEADERSHORT.tpl`, keep the selector at least as specific as the inline rule (see `info.txt` in each theme for details).

Each theme's `info.txt` documents the layout, file list and design decisions in detail.

## Compatibility

- OSCam and OSCam-emu builds with WebIf template support (the `httptpl` mechanism).
- Modern desktop and mobile browsers (CSS custom properties, CSS grid, ES5-compatible JavaScript).

## Credits

- Built on top of the OSCam WebIf template system and OSCam's original `jscript.js` / stylesheet.
- Theme designs and enhancements: generated for OpenE2 oscam-addons.
