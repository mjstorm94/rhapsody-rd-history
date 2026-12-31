# Rhapsody Rd & Bethel Blacktop Evolution (1832–2026)

An interactive, single-file scrollytelling map tracking 194 years of federal land patents, 1908 plat records, property splits, deed transfers, house builds, water wells, and road/utility changes across 16 parcels in Section 31, Township 16N, Range 31W (Washington County, Arkansas).

**Live Demo:** https://mjstorm94.github.io/rhapsody-rd-history/

## Features

- **Zero external dependencies:** A single self-contained `index.html` (inline CSS, SVG, and JavaScript) that works on any desktop or phone browser and even offline.
- **Scroll-synced SVG animations:** Persistent SVG nodes with animated parcel color transitions, highlight pulses, newly split boundary sweeps, house/mobile-home pop-ins, well ripples, floating change callouts, driveway draw-ins, and water main draw-ins (`prefers-reduced-motion` supported).
- **Mobile-first layout:**
  - Pinned sticky map with compact `←` / `▶ Play` / `→` controls and a live caption during playback.
  - Slide-up **bottom-sheet parcel inspector** on phones/tablets (hidden by default so it never covers scrolling chapters).
  - **3-level Zoom** (`1×` / `1.7×` / `2.4×`) with auto-centering on the active chapter's focus parcels, plus **Fullscreen** mode.
  - Built-in **Light & Dark themes** matching device preference, plus a manual toggle.
- **Unlisted by default:** Includes `robots.txt`, `_headers`, and `noindex` meta tags to discourage search-engine indexing.

## How to Adapt This for Your Own Family Property

All data lives inside one `<script>` block in [`index.html`](index.html):

1. **Swap the color groups (`FAMILY_COLORS` & `FAMILY_NAMES`):**
   Define the families or owner groups you want to highlight on the map (using semantic CSS variables like `--chart-1` through `--chart-5` and `--success`).
2. **Trace your parcels (`GEOM`):**
   Update each parcel's SVG shape inside `viewBox="0 0 980 590"` — either a rectangle (`{ type: 'rect', x, y, w, h, lx, ly, hx, hy, wx, wy }`) or polygon (`{ type: 'poly', pts: 'x1,y1 x2,y2 ...', ... }`).
   - `lx, ly` = label center; `hx, hy` = optional house icon; `wx, wy` = optional well icon.
   - Trace straight off a county GIS screenshot, plat map, or survey plat.
3. **Update roads, creeks & historic farm borders (SVG markup):**
   Edit the static `<path>` and `<polygon>` elements inside `<svg id="rhapsody-map">` for your roads, creeks, water lines, and original farm boundaries (`#layer-farms`).
4. **Fill in parcel details (`PARCEL_INFO`):**
   For each parcel ID, enter `address`, `parcel` (county parcel number), `origin`, `acres`, `built`, `well`, `chain` (full deed chain), and `note`.
5. **Write your timeline (`ERAS`):**
   Add as many chronological chapters as you like. Every chapter specifies:
   - `id`, `short`, `category`, `title`, `desc`, `bullets`
   - `focusParcels` (tappable focus chips + auto-zoom center)
   - `splits` & `owners` (mapping every parcel ID)
   - `labels`, `built` (`'house'` or `'mobile'`), `wells`, `road`, `roadStage` (`0`–`3`), and `wwa` (`true`/`false` utility line draw-in)
6. **Update the bottom 4-card summary & `<title>`** to match your location and research sources.

> **Tip:** Check three free Arkansas sources when researching your own family tract:
> - **BLM General Land Office** (`glorecords.blm.gov`) for original 1830s–1860s federal land patents & survey plats.
> - **County Archives historical deed books & plat books** (e.g., Washington County Archives at `chronicle.washingtoncountyar.gov` for 1834–1991 deeds and the 1908 Plat Book).
> - **County assessor portals** (e.g., `actDataScout`) for modern property ledgers, deed books/pages, and survey plats — they often show exact build years and pre-split parcel history.

## Hosting Options (Free)

- **GitHub Pages:** Fork or push this repo, open **Settings → Pages**, and serve the `main` branch root (`/`).
- **Netlify Drop:** Drag this folder onto https://app.netlify.com/drop (honors `_headers` and `robots.txt`).
