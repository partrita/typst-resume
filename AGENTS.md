# AGENTS.md

## Overview

Plain-text YAML-driven resume template built with Typst and managed with Pixi.

## Project Structure

- `src/main.typ`: Typst entrypoint; loads `/src/config.yaml` and `sys.inputs.at("data", default: "/src/contents.en.yaml")`.
- `src/template.typ`: Minimal two-column resume layout (`71%` left pane, `29%` right pane with thin left border and no background fill), Font Awesome 6 icons, circular portrait, and `Last updated` / page-number footer.
  - Left pane: `Experience`, `Education`, `References` (each item wrapped in `block(breakable: false)`, headings in `block(sticky: true)`, bullets via `list.item` for hanging indentation).
  - Right pane: `Skills`, `Languages`, `Other Experience`.
- `src/config.yaml`: Single unified `font.family` (`Pretendard`), Font Awesome 6 icon fonts, typography sizes/spacing, and quoted hex color theme presets.
- `src/contents.en.yaml`, `src/contents.ko.yaml`: Plain-text, markup-free resume content files (no `Summary` section rendered).
- `src/fonts/`: Bundled static font files (`Pretendard-{Regular,Medium,Bold}.otf`, `Font Awesome 6 *.otf`).
- `src/assets/`: Portrait image (`portrait.png`) and README preview (`demo.png`).
- `.github/workflows/release.yml`: Dry-run compile on `main` push/PR; compiles every `src/contents*.yaml` (e.g. `src/contents.yaml` and `src/contents.ko.yaml`) and attaches PDFs to GitHub Releases on `v*` tags.

## Commands

```bash
pixi run build
pixi run typst fonts --font-path src/fonts
```

## Key Conventions

- No markup in YAML: Render all YAML strings literally as `text` content (never `eval()`).
- Quoted hex colors: Always quote hex colors in `src/config.yaml` (e.g., `"#2e3440"`) so YAML does not treat `#` as a comment.
- Root-relative Typst paths: Always pass `--root . --font-path src/fonts` to `typst compile` so `/src/...` paths and bundled fonts resolve identically locally and in CI.
