---
brand_id: whynot
kind: brand
summary: "Team WhyNot 아웃도어 탐사팀 아이덴티티 — 활동 브리핑·운영 안내·세미나 발표, Obsidian·Mineral 중립색 + Signal 단일 강조, Technical Exploration × Technical Minimalism"
keywords: [outdoor, exploration, field-briefing, team-operations, technical-minimal]
primary_color: "#101211"
---

# Team WhyNot Brand Specification

> Identity-only preset. No SVG page roster — pages are composed freely under these constraints.
> Source package: Team WhyNot Design Guidelines v1.0, Signature Graphics v1.0, Icon System v1.0, existing logo PNG.

## I. Brand Overview

| Property | Value |
|---|---|
| Brand Name | Team WhyNot (팀와이낫) |
| Use Cases | 비상업적 복합 아웃도어 탐사팀의 활동 브리핑, 운영·시스템 안내, 세미나 발표, 협력 단체 소개 |
| Audience | 팀원(컴퓨터에 익숙하지 않은 팀원 포함), 협력 단체 |
| Design Direction | Technical Exploration (탐사 지도·기록의 시각 언어) × Technical Minimalism (그 요소를 간결하게) |
| Tone | 탐사 기록지처럼 사실 중심, 차분하고 정확함 |

## II. Color Scheme

| Role | HEX | Provenance | Notes |
|---|---|---|---|
| primary (Obsidian) | `#101211` | fact | Guidelines v1.0 색상 장 — 기본 어두운색. 표지·섹션 바탕, 밝은 바탕 위 제목·본문 |
| secondary (Basalt) | `#252A27` | fact | 보조 어두운색 — 어두운 구획, 표 머리글, 패널 |
| accent (Signal) | `#C9DD3B` | fact | 강조 — 화면의 약 5~10%만. 작은 표시·구분선·핵심 수치 배경 |
| neutral (Limestone) | `#A8B0A9` | fact | 보조 중립색 — 어두운 바탕 위 보조 글자, 경계선 |
| bg (Mineral) | `#E9EBE3` | fact | 기본 밝은색 — 밝은 문서 바탕, 어두운 바탕 위 본문 |
| paper | `#FFFFFF` | fact | 인쇄용 흰색 — 인쇄 바탕, 밝은 바탕 위 패널 |
| text | `#101211` | fact | 밝은 바탕 본문 (어두운 바탕 본문은 Mineral `#E9EBE3`) |
| text-secondary (light bg) | `#4B524D` | user | 파생값 — Limestone을 밝은 바탕 대비 4.5:1 이상으로 어둡게. 캡션·설명 |
| hairline (light bg) | `#CDD1C9` | user | 파생값 — 표 행 구분선·격자 |

- **Light background** (Mineral / white): Obsidian 글자. Signal은 어두운 글자가 올라가는 면이나 작은 표시(밑줄·막대·점)로만 — **Signal을 글자색으로 쓰지 않음**.
- **Dark background** (Obsidian / Basalt): Mineral 글자, 보조 글자는 Limestone. 짧은 강조 글자나 선에 Signal 허용.
- Chart series: Obsidian → Limestone, 강조할 한 계열·막대만 Signal (user).
- 상태는 색만으로 구분하지 않고 글자·기호를 함께 표기. 안전 표지·위험 표시는 해당 색의 공식 안전 의미가 우선.
- 그림자·그라데이션 없음.

## III. Typography

| Role | Family | Weight |
|---|---|---|
| title (Korean) | `"Pretendard ExtraBold", Pretendard, "Malgun Gothic", sans-serif` | ExtraBold (800, separate family name) |
| label / subheading / table header | `"Pretendard SemiBold", Pretendard, "Malgun Gothic", sans-serif` | SemiBold (600, separate family name) |
| body | `Pretendard, "Malgun Gothic", sans-serif` | Regular (400) |
| emphasis (English titles, short Latin labels, section names) | `"Space Grotesk", Pretendard, sans-serif` | 400 / 700 |
| code (log numbers, codes, coordinates, page numbers, folder names) | `"IBM Plex Mono", Pretendard, monospace` | 400 — rare accent only |

> **Font policy exception (team instruction 2026-11-30):** Team WhyNot decks MUST use all three guideline typefaces — Pretendard, Space Grotesk, IBM Plex Mono — instead of the install's Pretendard-only lock. Barlow (an earlier candidate) is excluded. A Korean sentence that mixes Latin words and digits stays in Pretendard; Space Grotesk is only for short English labels. All three are SIL OFL 1.1; static TTFs ship in `assets/fonts/` and `setup_whynot` installs them. Export embeds the installed TTF faces; machines that edit or present the deck should still install them (embedded Hangul can re-wrap in PowerPoint).

## IV. Logo

| File | Form | Usage |
|---|---|---|
| `../images/whynot_logo.png` | Existing round badge (1500×1500 PNG, white background included) | Cover or closing page only |

- Usage: **cover-only** — one placement on the cover or the closing page; never stamp every page
- Use the whole image including its white background; keep the aspect ratio (`preserveAspectRatio="xMidYMid meet"`, no-crop)
- On a dark background, place the white square as-is like a badge
- Minimum: the rope border and the bottom "SINCE 2024" text must stay legible — about 128px or larger on a 1280×720 slide
- Forbidden until the team agrees: remastering, reshaping, vectorizing, recoloring, cropping the white background

## V. Voice & Tone

- Formality: neutral (존댓말 평서문 "~합니다", 공문체는 피함)
- Person: none — 주어는 역할로 ("관리자가", "팀원은")
- Emoji: forbidden
- Abbreviations: spell-out-first
- Titles state one page's point in one sentence; on-slide actions use short noun/verb phrases ("활동 폴더 열기", "마감 표시", "보관본 확인")
- Avoid big paragraphs; separate what people do from what automation does
- Dated results carry their record time ("2026-11-23 15:48 KST 기준"); unclear status stays a check item, never a firm claim
- Decks shared outside the team name people by role, not by name

## VI. Icon Style

- Preference: linear (stroke)
- Library: project icon library `whynot` — `../icons/whynot/` (stroke = currentColor, deck-wide `stroke-width="1.5"`)
  - 36 Team WhyNot Icon System v1.0 originals (24×24 grid, line 1.65, round caps/joins): mountain, cave, water, rope, folded-map, compass, backpack, carabiner, headlamp, helmet, radio, tape-measure, first-aid, hazard, weather, life-jacket, evacuation, safety-check, training, field-manual, skills-practice, calendar, time, checklist, member, team, role-id, budget, receipt, funding, field-log, photo, video, archive, data-chart, report
  - 20 same-style `tabler-outline` supplements (MIT) for concepts the team set lacks: folder, folder-open, folder-plus, folder-cog, cloud-upload, mail, table, settings, file-text, copy, arrows-exchange, refresh, book, lock, eye, download, shield-check, player-play, pencil, arrow-right
- Use `<use data-icon="whynot/<name>" ... fill="<HEX>" stroke-width="1.5"/>`; prefer the team original over a supplement with the same meaning
- First-aid / hazard / evacuation icons are document wayfinding aids — they never replace official safety or emergency signs

## VII. Visual Assets

- Logo: `../images/whynot_logo.png`
- Signature graphics (transparent 1920×1080 PNG + SVG, `../images/WN_<NN>_<name>_<mode>.{png,svg}`), modes `dark` (on Obsidian/Basalt) · `light` (on Mineral/white) · `signal` (on Signal):
  - `01_terrain_lines` — cover, report cover, section start (core)
  - `02_exploration_route` — overview, plan, journey (optional)
  - `03_field_frame` — photo-led slides, zone frame (core)
  - `04_signal_geometry` — dynamic cover, section transition (optional)
  - `05_terrain_planes` — cover, team intro (optional)
  - `06_reference_grid` — data / technical support (optional)
- Rules: one main graphic per cover or section page; ordinary body pages are pattern-free by default. Most graphics weigh to the right, leaving the left title zone empty — keep titles left (Field Frame sits on the outer edge). Drop a graphic that collides with the header or navigation. Contours, routes, and grids are fictional decoration — never map, navigation, or survey data.
- Layout conventions observed in the 2026-11-30 sample deck (not locked here; a future Layout template owns them): 16:9 1280×720, margins 64 / 48 / 40, left-aligned start line, title 40 · lead 26 · body 24 · table 20 · label 18 · footnote 16, header band with `TEAM WHYNOT · …` in Space Grotesk and a section marker (Obsidian text + Signal underline), IBM Plex Mono page number `03 / 11`, corners 0–4px.
