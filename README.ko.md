# Resume (Typst + YAML)

[English](README.md) | 한국어

[![Build and Release Resume](https://github.com/partrita/resume/actions/workflows/release.yml/badge.svg)](https://github.com/partrita/resume/actions/workflows/release.yml)
[![Latest Release](https://img.shields.io/github/v/release/partrita/typst-resume)](https://github.com/partrita/typst-resume/releases/latest)
[![Typst](https://img.shields.io/badge/Typst-0.12.0-239dad?logo=typst)](https://typst.app/)

[Typst](https://typst.app/) 기반의 순수 텍스트 YAML 이력서 템플릿입니다. 한국어와 영문 이력서 내용을 별도의 YAML 파일에 작성하고, `src/config.yaml`에서 폰트와 색상을 설정한 뒤, 버전 태그를 푸시하면 GitHub Actions가 PDF를 자동으로 빌드해 릴리스합니다.

![Resume Preview](src/assets/demo.png)

## 빠른 시작

### 1. 포크 및 커스터마이징

1. GitHub에서 **이 리포지토리를 포크(Fork)**합니다.
2. `src/contents.yaml`(영문), `src/contents.ko.yaml`(한국어)에 **이력서 내용을 작성**합니다 (마크업 없는 순수 텍스트만 사용).
3. `src/assets/portrait.png`의 **프로필 사진을 교체**합니다 (사진을 숨기려면 `show_profile_image: false`, 모양은 `profile_image_shape`에서 `"circle"` 또는 `"rectangle"` 선택).
4. `src/config.yaml`에서 **폰트, 아이콘, 색상, 구분선, 레이아웃을 설정**합니다:
   - `font.family`: `"Pretendard"` (또는 `src/fonts/`에 포함된 폰트 패밀리명).
   - `font.icon`: `"phosphor"`, `"fontawesome"`, `"tabler"`, `"material"` 중 선택.
   - `colors`: Nord 컬러 테마 기반이며, 주석 처리된 `accent` 색상 중 선택하거나 따옴표로 감싼 hex 색상을 직접 입력합니다.
   - `lines`: `horizontal_dash`와 `vertical_dash`로 수평선/수직선 스타일(`"solid"`, `"dashed"`, `"dotted"`, `"dash-dotted"` 등) 지정.
   - `layout`: `left_width` / `right_width`(기본 `"71%"` / `"29%"`)로 좌우 패널 비율을 조절하고, `left` / `right` 목록으로 섹션 위치와 순서를 변경합니다.

### 2. 로컬 컴파일 ([pixi](https://pixi.sh/) 또는 Typst `0.12.0+` 필요)

```bash
# pixi 사용 시
pixi run build

# typst 직접 실행 시 (영문 / 한국어)
typst compile --root . --font-path src/fonts --ignore-system-fonts --input data=/src/contents.yaml src/main.typ resume-en.pdf
typst compile --root . --font-path src/fonts --ignore-system-fonts --input data=/src/contents.ko.yaml src/main.typ resume-ko.pdf
```

포함된 번들 폰트 패밀리 목록 확인:

```bash
typst fonts --font-path src/fonts --ignore-system-fonts
```

## 자동 릴리스

- **드라이런 검증:** `main` 브랜치에 푸시하거나 PR을 열면 모든 이력서 YAML을 컴파일해 문법 및 폰트 오류를 사전에 검증합니다.
- **릴리스:** 버전 태그(`v*`)를 푸시하면 `resume-en.pdf`와 `resume-ko.pdf`를 빌드해 새 GitHub Release에 첨부합니다:

```bash
git tag v1.0.0
git push origin v1.0.0
```
