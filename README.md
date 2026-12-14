# Resume (Typst + YAML)

[![Build and Release Resume](https://github.com/partrita/resume/actions/workflows/release.yml/badge.svg)](https://github.com/partrita/resume/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/partrita/resume)](https://github.com/partrita/resume/releases/latest)
[![Typst](https://img.shields.io/badge/Typst-0.12.0-239dad?logo=typst)](https://typst.app/)

A plain-text YAML-driven resume template built with [Typst](https://typst.app/). Edit your Korean and English content in separate YAML files, customize fonts and colors in `config.yaml`, and let GitHub Actions compile and publish PDFs on version tags.

![Resume Preview](src/assets/demo.png)

## Quick Start

1. Edit your resume content in `src/` (e.g., `src/contents.en.yaml`, `src/contents.ko.yaml`; plain text only, no markup).
2. Customize fonts and colors in `src/config.yaml`:
   - Fonts must match family names in `src/fonts/` (e.g., `"Pretendard Variable"`).
   - Hex colors must be quoted (e.g., `"#2e3440"`) so YAML does not treat `#` as a comment.
3. Compile locally (with [pixi](https://pixi.sh/) or Typst `0.12.0+`):

```bash
# Using pixi
pixi run build

# Or using typst directly (English / Korean)
typst compile --root . --font-path src/fonts --input data=/src/contents.en.yaml src/main.typ resume-en.pdf
typst compile --root . --font-path src/fonts --input data=/src/contents.ko.yaml src/main.typ resume-ko.pdf
```

To list available bundled font family names:

```bash
typst fonts --font-path src/fonts
```

## Automated Releases

- Dry-run check: Every push or pull request to `main` compiles both PDFs to catch syntax or font issues early.
- Release: Pushing a version tag (`v*`) compiles `resume-en.pdf` and `resume-ko.pdf` and attaches them to a new GitHub Release:

```bash
git tag v1.0.0
git push origin v1.0.0
```
