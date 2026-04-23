# slidev-bull

Slidev theme for Bull / Eviden corporate presentations.  
Fully containerized — **Docker is the only requirement**.

---

## Requirements

- [Docker](https://docs.docker.com/get-docker/) & Docker Compose

No Node.js required on your machine.

---

## Quick start

```bash
make
```

Open [http://localhost:3030](http://localhost:3030) in your browser.

Press `F` for fullscreen, `O` for overview, `D` to toggle dark/light mode.

---

## Project structure

```
slidev-bull/
├── slides.md               ← your presentation (entry point)
├── examples/
│   ├── layouts.md          ← complete layout reference
│   ├── pro.md              ← tech / observability demo
│   └── fun.md              ← Star Wars / Matrix / LOTR demo
├── bull/                   ← theme (layouts, styles)
├── public/                 ← images and assets
├── setup/                  ← Slidev extensions (laser, shortcuts)
├── docker/                 ← Dockerfiles
└── scripts/                ← start and export scripts
```

---

## Available layouts

| Layout | Usage |
|--------|-------|
| `cover` | Title / opening slide |
| `default` | Standard content slide |
| `center` | Centered content — key message, stat |
| `section` | Section divider (red) |
| `section-blue` | Section divider (navy) |
| `section-grey` | Section divider (grey / slate) |
| `two-cols` | Two columns — optional `title:` |
| `two-cols-header` | Shared header + `::left::` / `::right::` |
| `three-cols` | Three columns — `::center::` / `::right::` |
| `quote` | Large quotation on red background |
| `fact` | Big number / key stat |
| `statement` | Bold affirmation on navy background |
| `image-left` | Image left + content right — `image:` required |
| `image-right` | Content left + image right — `image:` required |
| `full` | Full-screen, no padding |
| `closing` | End slide — `presenter:` and `date:` required |

See `examples/layouts.md` for copy-paste examples of every layout.

---

## Examples

```bash
make layouts   # complete layout reference
make pro       # tech / observability demo
make fun       # Star Wars / Matrix / LOTR demo
```

---

## Light / Dark mode

Press **`D`** during the presentation to toggle.

Force a mode at startup:

```bash
make up-dark
make up-light
```

Or in `slides.md` frontmatter:

```yaml
colorSchema: light   # or dark / auto
```

---

## Laser pointer

Press **`L`** to activate the laser pointer. **`L`** or **`Esc`** to deactivate.  
Also available in the navigation bar (✦ icon).

---

## Export

```bash
make export
```

Generates `output/slides.pdf` and `output/slides.pptx`.

Custom file:

```bash
SLIDES_FILE=examples/pro.md make export
```

> **Note:** Text in the PPTX is rendered as vectors (not editable). For editable slides, use PowerPoint's built-in PDF import.

---

## Commands

```bash
make              # Start slides.md → http://localhost:3030
make up-dark      # Force dark mode
make up-light     # Force light mode
make fun          # Start examples/fun.md
make pro          # Start examples/pro.md
make layouts      # Start examples/layouts.md
make export       # Export PDF + PPTX to ./output/
make build        # Build static SPA
make update       # Update npm dependencies
make down         # Stop containers
make clean        # Stop containers + delete node_modules volumes
make logs         # Stream container logs
```

---

## Offline

All fonts (Montserrat, Roboto) are bundled via `@fontsource` packages.  
No CDN calls — the presentation runs fully offline once the Docker image is built.

---

## Keyboard shortcuts

| Key | Action |
|-----|--------|
| `→` / `Space` | Next slide |
| `←` | Previous slide |
| `Enter` / `PageDown` | Next (remote clicker) |
| `Backspace` / `PageUp` | Previous (remote clicker) |
| `Home` | First slide |
| `End` | Last slide |
| `O` | Overview |
| `D` | Toggle dark / light |
| `F` | Fullscreen |
| `L` | Laser pointer |
| `C` | Drawing mode |

---

## License

AGPL-3.0 — [Thomas Bourcey](https://github.com/SckyzO) · thomas.bourcey@bull.com
