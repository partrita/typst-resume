# Resume (Typst + YAML)

English | [한국어](README.ko.md)

[![Build and Release Resume](https://github.com/partrita/resume/actions/workflows/release.yml/badge.svg)](https://github.com/partrita/resume/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/partrita/typst-resume)](https://github.com/partrita/typst-resume/releases/latest)
[![Typst](https://img.shields.io/badge/Typst-0.12.0-239dad?logo=typst)](https://typst.app/)

A plain-text YAML-driven resume template built with [Typst](https://typst.app/). Edit your content in separate YAML files, customize fonts and colors in `config.yaml`, and let GitHub Actions compile and publish PDFs on version tags.

![Resume Preview (v0.1.4 Korean sample)](assets/preview-v014.png)

## Quick Start

### 1. Fork & Customize

1. Fork this repository on GitHub.
2. Edit your resume content in `src/contents.yaml` (plain text only, no markup).
3. Replace your portrait at `src/assets/portrait.png` (or set `show_profile_image: false` in `src/config.yaml`), and choose `profile_image_shape` (`"circle"` or `"rectangle"`).
4. Customize fonts, icons, colors, divider lines, and layout in `src/config.yaml`:
   - `font.family`: `"Pretendard"` (or any font in `src/fonts/`).
   - `font.icon`: `"phosphor"`, `"fontawesome"`, `"tabler"`, or `"material"`.
   - `colors`: Nord color theme with selectable `accent` presets (default `"#5e81ac"`) or your own quoted hex colors.
   - `lines`: `horizontal_dash` and `vertical_dash` (`"solid"`, `"dashed"`, `"dotted"`, `"dash-dotted"`, etc.).
   - `layout`: `left_width` / `right_width` (default `"71%"` / `"29%"`) and `left` / `right` section order.

### 2. Compile Locally (with [pixi](https://pixi.sh/) or Typst `0.12.0+`)

With pixi:

```bash
pixi install
pixi run build
```

With the Typst CLI directly (English / Korean):

```bash
typst compile --root . --font-path src/fonts --ignore-system-fonts --input data=/src/contents.yaml src/main.typ resume-en.pdf
typst compile --root . --font-path src/fonts --ignore-system-fonts --input data=/src/contents.ko.yaml src/main.typ resume-ko.pdf
```

To list available bundled font family names:

```bash
pixi run typst fonts --font-path src/fonts --ignore-system-fonts
```

## Automated Releases

- Dry-run check: Every push or pull request to `main` compiles both PDFs to catch syntax or font issues early.
- Release: Pushing a version tag (`v*`) compiles pdf files and attaches them to a new GitHub Release:

```bash
git tag v1.0.0
git push origin v1.0.0
```
