# CLAUDE.md

This file is the project entry point for Claude Code. The ppt-master skill lives at `.claude/skills/ppt-master/` and is auto-discovered by Claude Code.

> **Cross-harness (dual-host)**: [`AGENTS.md`](AGENTS.md) is the Codex-side execution-rules layer — it references this file as SSOT and only adds enforcement, so content edits here do not need mirroring there. `.codex/skills/` holds **generated** Codex discovery stubs: after editing any `.claude/skills/<name>/SKILL.md` frontmatter, run `python3 .claude/skills/ppt-master/scripts/sync_codex_stubs.py` (never hand-edit stubs; `preflight.py` fails while they are stale). Skill content itself lives only in `.claude/skills/`.

**Route before full-load (mandatory)**: for a presentation request, first read
[`.claude/skills/ppt-master/workflows/routing.md`](.claude/skills/ppt-master/workflows/routing.md).
Select the route there, then read only the selected execution owner(s) in full.
Do not preload the main SVG skill for a direct-PPTX route. For a repository edit,
read the owner of the contract being changed; the main skill is authoritative only
for the main SVG family and the shared SVG steps that explicitly invoke it.

## Team WhyNot Fork Defaults (standing preference)

This repository is the Team WhyNot distribution of slide-master. These defaults
are the team's standing instructions and apply to every request in this repo
unless the user says otherwise in the current conversation:

- **Brand**: every new SVG-authored deck (main pipeline, topic research, strict
  beautify) treats the brand workspace
  `.claude/skills/ppt-master/templates/brands/whynot/` as if the user had
  supplied it as an explicit Step 3 template path. Install it at Step 3 like any
  explicit brand path (identity locked, page structure free). Skip it only when
  the user names another brand/deck path or asks for no brand. Direct-PPTX
  routes (template fill, native enhance) keep their source design.
- **Python**: run repo scripts with the project venv — `.venv\Scripts\python.exe`
  (Windows) or `.venv/bin/python` (macOS/Linux). If `.venv` is missing, tell the
  user to run `setup_whynot.ps1` / `setup_whynot.sh` once (see README) instead
  of installing packages globally. On Windows add `-X utf8` when output contains
  Korean.
- **Team members' names**: decks shared outside the team name people by role.

## Project Overview

PPT Master is a presentation workflow package with SVG-authoring and direct-PPTX
route families. The main SVG family uses Strategist → Image_Generator → Executor
to convert source documents into editable DrawingML. Direct-PPTX routes preserve
an existing PowerPoint package and use their own execution gates.

**Main SVG Pipeline**: `Source Document → Create Project → [Template] → Strategist confirmation stage → [Image_Generator] → Executor Live Preview → Quality Check → Post-processing → Export PPTX`

**Route selection authority**:
[`.claude/skills/ppt-master/workflows/routing.md`](.claude/skills/ppt-master/workflows/routing.md)
owns the complete matrix and wins over every summary below (owner pointers:
[Execution Pointers](#execution-pointers)).

An ambiguous PPTX optimization request stays in the router until its one
discriminator question resolves whether the deck is 1:1 beautify or
re-architectable source. Do not load either full owner before that answer.

## Execution Ownership

- The selected skill or workflow owns its confirmations, preflight, validation,
  recovery, export, and completion gates. This root file adds none.
- Shared scripts do not transfer gate ownership between SVG and direct-PPTX
  families.
- Topic research, template creation, and post-route workflows load the next
  owner only when their own procedure declares a handoff.

## Font Policy (install-local, standing preference)

- **Team WhyNot decks** (the default here — see Team WhyNot Fork Defaults) use the brand guideline's three families and nothing else: **Pretendard** (Korean titles/body; weight cuts `"Pretendard ExtraBold"` / `"Pretendard SemiBold"`), **Space Grotesk** (English titles, short Latin labels, section names), **IBM Plex Mono** (rare accent: log numbers, codes, page numbers, folder names). The whynot brand spec §III declares the stacks; lock them as a template-declared skin (single plan, no alternative families). Do not propose other families unless the user explicitly asks in the current conversation.
- Decks without the whynot brand (the user opted out or named another brand) fall back to the upstream rule: **Pretendard** as the fixed family, hierarchy from weight/size. Direct-PPTX routes preserve source fonts unless their selected owner says otherwise. Full contract: [`strategist.md §g` install-local font lock](.claude/skills/ppt-master/references/strategist.md).
- Font files: [`.claude/skills/ppt-master/assets/fonts/`](.claude/skills/ppt-master/assets/fonts/) — `Pretendard/` (OTF), `Pretendard-TTF/`, `SpaceGrotesk/`, `IBMPlexMono/` (all SIL OFL). `setup_whynot.ps1` / `.sh` installs the TTFs per-user except Space Grotesk (skipped by default — it can clash with Adobe Fonts; `-WithSpaceGrotesk` / `--with-space-grotesk` installs it). Export embeds the Pretendard / Space Grotesk / IBM Plex Mono TTF faces, installed ones first, else from `assets/fonts/` (`--no-embed-fonts` skips), but machines that edit or present the deck still need them installed.

## Required Conventions

- **Korean deck copy (team standing rule)** — every Korean deck's visible slide text and speaker notes follow [`korean-ppt-writing/SKILL.md`](.claude/skills/korean-ppt-writing/SKILL.md): read it before writing or revising slide copy, and run its §6 checklist before export. A brand or deck-specific rule that conflicts wins over it.
- **Repo-wide style rules** — when editing prompt files under [`.claude/skills/ppt-master/references/`](.claude/skills/ppt-master/references/), Python under [`.claude/skills/ppt-master/scripts/`](.claude/skills/ppt-master/scripts/), or any other code/prose in the repo, follow the matching style rule in [`docs/rules/`](docs/rules/).
- **Markdown language consistency** — Markdown files under `.claude/skills/ppt-master/workflows/`, `.claude/skills/ppt-master/references/`, and `docs/`: new files mirror the language of their siblings; do not mix English scaffolding with Chinese paragraphs (or vice versa) inside one file. Chat replies are unaffected.

## Compatibility Boundary

- This repository is a workflow/skill package, not an app or service scaffold.
- Do NOT assume generic-project conventions like `.worktrees/`, `tests/`, or mandatory branch setup unless the user explicitly requests them.
- On conflict with a generic coding skill, prioritize the selected repo-local
  execution owner. The main [`ppt-master/SKILL.md`](.claude/skills/ppt-master/SKILL.md)
  has that role only when routing selected the main SVG family or an explicit
  shared-SVG handoff.

## Execution Pointers

Commands and defaults belong to the selected owner; use these pointers instead
of treating a root-level command list as a gate checklist.

| Work | Runtime authority |
|---|---|
| Route selection | [`routing.md`](.claude/skills/ppt-master/workflows/routing.md) |
| Main SVG generation and re-architecture | [`ppt-master/SKILL.md`](.claude/skills/ppt-master/SKILL.md) |
| Strict 1:1 SVG beautify | [`beautify-pptx.md`](.claude/skills/ppt-master/workflows/beautify-pptx.md) and only the shared main steps it invokes |
| Raw template fill | [`ppt-template-fill/SKILL.md`](.claude/skills/ppt-template-fill/SKILL.md) |
| Finished-PPTX native enhancement | [`native-enhance-pptx/SKILL.md`](.claude/skills/native-enhance-pptx/SKILL.md) |
| Standalone workflow inventory | [`workflows/index.md`](.claude/skills/ppt-master/workflows/index.md) |

## Core Directories

- `.claude/skills/ppt-master/references/` — role definitions and technical specifications.
- `.claude/skills/ppt-master/scripts/` — runnable tool scripts.
- `.claude/skills/ppt-master/scripts/docs/` — topic-focused script docs.
- `.claude/skills/ppt-master/templates/` — layout templates, chart templates, icon library, brand presets.
- `.claude/skills/ppt-master/workflows/` — standalone workflow files.
- `docs/` — user-facing documentation (FAQ, installation, technical design, templates guide, audio narration).
- `docs/rules/` — repo-wide style rules.
- `projects/` — user project workspace.
