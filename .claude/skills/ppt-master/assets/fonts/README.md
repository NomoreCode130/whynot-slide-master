# Bundled Fonts

## Team WhyNot set (default in this fork)

| Folder | Family | Version | License | Role |
|---|---|---|---|---|
| `Pretendard-TTF/` | Pretendard (Light / Regular / Medium / SemiBold / Bold / ExtraBold) | 1.3.9 | SIL OFL 1.1 (`LICENSE.txt`) | Korean titles + body; TTF build so PPTX export can embed it |
| `SpaceGrotesk/` | Space Grotesk (Light / Regular / Medium / Bold) | 2.0.0 ([floriankarsten/space-grotesk](https://github.com/floriankarsten/space-grotesk)) | SIL OFL 1.1 (`OFL.txt`) | English titles, short Latin labels |
| `IBMPlexMono/` | IBM Plex Mono (Regular / Medium / SemiBold) | 2.5.0 ([IBM/plex](https://github.com/IBM/plex)) | SIL OFL 1.1 (`LICENSE.txt`) | Rare accent: log numbers, codes, page numbers |

`setup_whynot.ps1` (Windows) and `setup_whynot.sh` (macOS/Linux) at the repository root install these TTFs for the current user, except Space Grotesk (skipped by default because an installed copy can clash with Adobe Fonts; `-WithSpaceGrotesk` / `--with-space-grotesk` installs it). `scripts/svg_to_pptx/pptx_package/fonts.py` (`EMBED_FAMILIES`) embeds all three families into exported PPTX files, taking installed faces first and falling back to these folders. Unmodified redistribution with the license files is permitted by the OFL.

## Pretendard (locked deck font on this install)

[Pretendard](https://github.com/orioncactus/pretendard) v1.3.9 — SIL Open Font License 1.1
(`Pretendard/LICENSE.txt`). Korean + Latin coverage in one family; the fixed typography
choice for every deck generated in this repo (see `references/strategist.md §g`
install-local font lock).

Bundled static cuts (OTF): Light(300) / Regular(400) / Medium(500) / SemiBold(600) /
Bold(700) / ExtraBold(800). The full 9-weight set is available from the upstream release.

### Family names as installed on Windows

| SVG `font-family` | Weight | Notes |
|---|---|---|
| `Pretendard` | 400 / 700 via `font-weight` | Regular and Bold fold into one family |
| `Pretendard Light` | use normal weight | separate installed family name |
| `Pretendard Medium` | use normal weight | separate installed family name |
| `Pretendard SemiBold` | use normal weight | separate installed family name |
| `Pretendard ExtraBold` | use normal weight | separate installed family name |

Recommended deck stack: `Pretendard, "Malgun Gothic", sans-serif` (tail is browser-preview
fallback only; the converter exports Pretendard into both the Latin and EA typeface slots —
registered in `scripts/svg_to_pptx/drawingml/utils.py DUAL_SCRIPT_FONTS`).

### Installing on another machine

`svg_to_pptx.py` embeds the installed Pretendard TTF faces the deck uses (`--no-embed-fonts`
skips). The OTF files here cannot be embedded (CFF outlines), so embedding needs the TTF build
installed; a face without one is skipped with a warning. On a machine without Pretendard,
PowerPoint draws the embedded glyphs but lays Hangul out wider than the installed font, so
line breaks can change — install Pretendard where the deck is edited or presented. To install: select all files in `Pretendard/` → right-click → **Install**
(Windows), or download from https://github.com/orioncactus/pretendard (macOS/Linux
supported upstream). SIL OFL permits free redistribution with the license file.
