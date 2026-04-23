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

Open [http://localhost:3031](http://localhost:3031) in your browser.

Press `F` for fullscreen, `O` for overview, `D` to toggle dark/light mode.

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
| `two-cols` | Two columns — add `title:` in frontmatter |
| `two-cols-header` | Shared header + `::left::` / `::right::` |
| `three-cols` | Three columns — `::center::` / `::right::` |
| `quote` | Large quotation on red background |
| `fact` | Big number / key stat |
| `statement` | Bold affirmation on navy background |
| `image-left` | Image left + content right — add `image:` |
| `image-right` | Content left + image right — add `image:` |
| `full` | Full-screen, no padding |
| `closing` | End slide — add `presenter:` and `date:` |

---

## Light / Dark mode

The theme supports both modes. Press **`D`** during the presentation to toggle.

To force a mode in `slides.md`:

```yaml
colorSchema: light   # or dark / auto
```

---

## Laser pointer

Press **`L`** to activate the laser pointer (red dot). Press **`L`** or **`Esc`** to deactivate.  
Also available in the navigation bar (☀ icon).

---

## Export

### PDF

```bash
make export
```

Generates `output/slides.pdf` using headless Chromium (via Playwright).

### PPTX

The same `make export` command also generates `output/slides.pptx` by converting the PDF through LibreOffice.

> **Note:** Text in the PPTX is rendered as vectors (not editable). For editable slides, use PowerPoint's built-in PDF import.

### Custom file

```bash
SLIDES_FILE=my-presentation.md make export
```

---

## Commands

```bash
make              # Start presentation at http://localhost:3030
make up-dark      # Force dark mode
make up-light     # Force light mode
make export       # Export PDF + PPTX to ./output/
make build        # Build static SPA
make update       # Update npm dependencies (regenerates package-lock.json)
make down         # Stop containers
make clean        # Stop containers + delete node_modules volume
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
