# Skills Setup

**Version:** 1.2
**Date:** Generated with opencode-starter
**Status:** Active. Reference for obtaining and registering agent skills.

**Changelog v1.2:** Adds `chrome-extensions` (Section 2) as an optional companion skill installed alongside `modern-web-guidance`; no workflow change.
**Changelog v1.1:** Adds `modern-web-guidance` (Section 7) and `security-audit` (Section 6), with the safe-use notes for each.
**Changelog v1.0:** First release: all 38 available skills, grouped by category, with tool-agnostic setup guidance.

---

## 1. What a skill is

A skill is a **folder**, not an app. It contains a `SKILL.md` (the instructions an agent reads when the skill triggers) and often a `references/` folder with supporting detail. Skills are portable: OpenCode, Claude Code, Cline, and other agent harnesses can load them from a skills directory. If your tool has no skill loader, you can still read `SKILL.md` directly and follow it manually — nothing about a skill requires a particular product.

**Setup note for each skill below:** obtain the skill folder, place it where your harness reads skills, and confirm the harness sees it. On OpenCode that is typically a skills directory under `~/.config/opencode/` or a project-level skills folder; check your tool's documentation for the exact location. Only `unslop` has a verified public source below — for the rest, search for the skill by name and use its published source; do not trust an unverified URL.

**Harness-specific skills** are flagged as such. They depend on a particular desktop app, browser extension, or connector and will not work in a different tool without an equivalent setup.

---

## 2. Browser & computer control

| Skill | Purpose / when to use | Setup note |
|---|---|---|
| `browser` | Open and read pages, click and fill forms, take screenshots, check console and network logs, profile performance. Use for web checks in the OpenCode desktop app. | OpenCode desktop tool. Requires the in-app browser tools enabled. |
| `built-in-browser` | Read before using the built-in browser pane (Claude desktop). Covers persistent sign-ins, reading pages as text, site approvals. | Claude-desktop-specific; needs an equivalent in your tool or read as guidance. |
| `chrome-browser` | Read before using Claude in Chrome, the browser extension acting in the user's real Chrome. | Chrome-extension-specific; needs the extension or read as guidance. |
| `chrome-extensions` | Build, debug and publish Manifest V3 Chrome extensions (`chrome.*` APIs, content scripts, side panel, Web Store publishing). Installed alongside `modern-web-guidance`; not used by these standards. | Obtain by name. Chrome-extension-specific; read as guidance if you don't build extensions. |
| `computer-use` | Read before controlling an app on the user's own computer (Finder, Settings, desktop apps) or looking at the screen. | Desktop-control-specific; needs the computer-use tools enabled. |

Optional MCP tools (Playwright headless Chrome, browser automation) are configured at the harness level, not as skills. Add them only if your tool supports MCP and you need screenshots or browser checks.

---

## 3. Design & visual

| Skill | Purpose / when to use | Setup note |
|---|---|---|
| `banner-design` | Design banners for social, ads, website heroes, creative assets, print. Multiple art directions, optional generated or supplied visuals. | Obtain by name from a skill registry or published source. |
| `brand` | Brand voice, visual identity, messaging frameworks, asset management, brand consistency. Use for branded content and style guides. | Obtain by name. |
| `brandkit` | Premium brand-kit images: brand-guideline boards, logo systems, identity decks, visual worlds. | Obtain by name. Requires an image-generation tool. |
| `brutalist-skill` (`industrial-brutalist-ui`) | Raw mechanical interfaces fusing Swiss typographic print with military terminal aesthetics. Data-heavy dashboards, portfolios, editorial sites. | Obtain by name. |
| `design` | Comprehensive: brand identity, design tokens, UI styling, logo generation (55 styles), corporate identity program, HTML presentations, banners, icons, social photos. | Obtain by name. Some actions need image generation. |
| `design-system` | Token architecture, component specs, slide generation. Three-layer tokens (primitive → semantic → component) as CSS variables. | Obtain by name. |
| `gpt-tasteskill` (`gpt-taste`) | Elite UX/UI and GSAP motion engineering: randomized layout, strict AIDA structure, wide editorial type, gapless bento grids, ScrollTriggers. | Obtain by name. |
| `image-to-code-skill` | For visually important web tasks: generate a design image, analyze it deeply, then implement the site to match. | Obtain by name. Requires image generation. |
| `imagegen-frontend-mobile` | Premium mobile app screen concepts inside phone mockups. Generates images only, no code. | Obtain by name. Requires image generation. |
| `imagegen-frontend-web` | Premium website design references: one separate horizontal image per section, consistent palette, varied composition. | Obtain by name. Requires image generation. |
| `minimalist-skill` (`minimalist-ui`) | Clean editorial interfaces: warm monochrome, typographic contrast, flat bento grids, muted pastels. No gradients or heavy shadows. | Obtain by name. |
| `redesign-skill` (`redesign-existing-projects`) | Upgrade existing websites/apps to premium quality: audit generic AI patterns, apply high-end standards without breaking functionality. | Obtain by name. |
| `soft-skill` (`high-end-visual-design`) | Agency-grade design: exact fonts, spacing, shadows, cards, animations; blocks cheap-looking defaults. | Obtain by name. |
| `stitch-skill` (`stitch-design-taste`) | Semantic design system for Google Stitch: generates `DESIGN.md` files enforcing premium, anti-generic UI. | Obtain by name. Useful only if you use Stitch. |
| `taste-skill` (`design-taste-frontend`) | Anti-slop frontend for landing pages, portfolios, redesigns. Reads the brief, infers direction, ships non-templated interfaces. | Obtain by name. The current default taste skill. |
| `taste-skill-v1` (`design-taste-frontend-v1`) | Original v1, preserved for projects depending on its exact behavior. | Obtain by name. Use only for backward compatibility. |
| `ui-styling` | shadcn/ui (Radix + Tailwind), Tailwind utility styling, canvas visuals. Accessible components, dark mode, design systems. | Obtain by name. |
| `ui-ux-pro-max` | UI/UX design intelligence: searchable styles, palettes, font pairings, UX guidelines, icons, GSAP presets, chart types, stacks. | Obtain by name. |
| `unslop` | Turn vibecoded, AI-looking UI into a designed interface. Audit, five-line direction, nine ordered fix passes. | **Verified source:** `https://github.com/heydamir/unslop` · CC BY 4.0 · by Damir Sokolovsky. Keep the credit. Clone, read `skills/unslop/SKILL.md` and `references/`, register the skill. Required by the Web & UX Standard. |

---

## 4. Documents & files

| Skill | Purpose / when to use | Setup note |
|---|---|---|
| `docs` | Editable docs people share and comment on; the default for any document (report, proposal, guide, cheat sheet). Exports to Word, PDF, Markdown, Google Docs. | Claude connector-specific; use an equivalent document tool in your harness or read as guidance. |
| `docx` | Create, read, edit Word documents and templates; extract, reorganize, insert images, find-and-replace, tracked changes. | Obtain by name; may need helper scripts installed. |
| `pdf` | Read/extract text and tables, merge, split, rotate, watermark, create, fill forms, encrypt/decrypt, extract images, OCR. | Obtain by name; may need PDF libraries installed. |
| `pptx` | Create, read, edit PowerPoint decks; extract text; combine or split; templates, layouts, notes, comments. | Obtain by name; may need helper scripts installed. |
| `xlsx` | Open, read, edit, fix spreadsheets (`.xlsx`, `.xlsm`, `.csv`, `.tsv`); formulas, formatting, charts, cleaning messy data. | Obtain by name; may need spreadsheet libraries installed. |
| `google-workspace` | Create or change Google Docs, Sheets, Slides, Drive files; includes helper scripts for positions and ranges. | Google connector-specific; needs Google account connection or read as guidance. |

---

## 5. Research & planning

| Skill | Purpose / when to use | Setup note |
|---|---|---|
| `deep-research` | Research across multiple sources, compare options, analyze trends, synthesize a comprehensive narrative report. Coordinates research subagents. | Obtain by name; requires an agent that can spawn subagents. |
| `morning` | Render a styled HTML morning brief or set it up as a recurring weekday task. Only when explicitly requested. | Claude-artifact-specific; adapt the output format for your tool or read as guidance. |
| `slides` | Strategic HTML presentations with Chart.js, design tokens, responsive layouts, contextual slide strategies. | Obtain by name. |
| `import-memory` | Import a memory export from another AI assistant conversationally and additively, treating content as data. | Claude-memory-specific; needs an equivalent memory store or read as guidance. |

---

## 6. OpenCode & utilities

| Skill | Purpose / when to use | Setup note |
|---|---|---|
| `opencode` | Any question about OpenCode itself: config, agents, commands, skills, tools, providers, models, MCP, CLI, TUI, desktop, web app, SDK, contributing. | OpenCode-specific; useful for setup questions here. |
| `report` | Report an OpenCode issue or bug: collect diagnostics, add reproduction context, publish via GitHub CLI. | OpenCode-specific; needs GitHub CLI. |
| `skill-creator` | Create, modify, improve, and evaluate skills. Run evals, benchmark variance, optimize trigger descriptions. | Obtain by name. Use it to author your own skills once comfortable. |
| `output-skill` (`full-output-enforcement`) | Override default truncation: enforce complete code generation, ban placeholders, handle token-limit splits cleanly. | Obtain by name. Use for exhaustive output tasks. |
| `security-audit` | Source-code security review before go-live: focused review of sign-in, authorization, uploads and payments; an optional full multi-step audit. MIT licensed. | Install with `npx skills add https://github.com/cloudflare/security-audit-skill --skill security-audit`. Default to the focused review; run the full audit only inside a sandbox with no network access. Use only a model approved for private code, and write results outside the repository. |

---

## 7. UI review

| Skill | Purpose / when to use | Setup note |
|---|---|---|
| `web-design-guidelines` | Review UI code for Web Interface Guidelines compliance. Use when asked to review UI, check accessibility, audit design, or check best practices. | Obtain by name. |
| `modern-web-guidance` | Current best practice for HTML, CSS and client-side JavaScript (layout, dialogs, scroll and motion, performance, forms). Consult it when writing front-end code. Code Apache 2.0, guides CC BY 4.0 (by Google Chrome team); keep the credit. | Install with `npx skills add GoogleChrome/modern-web-guidance` rather than the auto-updating install, so guidance changes only when you update it. Check its telemetry setting and turn it off if you prefer. Where it disagrees with your own standards, yours win. |

---

## 8. Setup checklist

Work through this one by one in whatever tool you use:

1. Find where your harness reads skills (user-level and project-level directories).
2. Clone `unslop` from its verified GitHub source; read `SKILL.md` and `references/`; keep the CC BY 4.0 credit.
3. Obtain the design skills you actually need — you do not need all 19 on day one. Start with `taste-skill`, `ui-ux-pro-max`, `web-design-guidelines`, then add others as their trigger applies.
4. Obtain the document skills whose file types you work with (`docx`, `pdf`, `pptx`, `xlsx`).
5. Install helper libraries those skills need (PDF, spreadsheet, PowerPoint tools) if the skill requires them.
6. Enable MCP-based browser or Playwright tools only if your harness supports them and you need screenshots or browser checks.
7. Skip the harness-specific skills (built-in-browser, chrome-browser, computer-use, docs, google-workspace, morning, import-memory, report, opencode) unless you use the matching product; read them as general guidance otherwise.
8. Confirm each skill loads: ask your agent to list the skills it sees.
9. If a skill does not load, read its `SKILL.md` directly and follow it as written instructions.
10. Use `skill-creator` later to write your own skills once the pattern is familiar.

---

*End of standard.*
