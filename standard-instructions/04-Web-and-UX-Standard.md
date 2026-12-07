# Web & UX Standard

**Version:** 1.4
**Date:** Generated with opencode-starter
**Status:** Active. Reference for every screen built, web or mobile.

**Changelog v1.4:** Part B adds long lists next to an action: show about 7 items, the rest behind "Show N more", and keep the action in view.
**Changelog v1.3:** Part B adds a design-review checklist (Nielsen's 10 usability heuristics), names the platform guidelines to follow when unsure, and lists five WCAG 2.2 checks that automated tools usually miss.
**Changelog v1.2:** New Section 7: demos and prototypes start with an approved brief, and vague words such as "app" are resolved before building.
**Changelog v1.1:** Section 1 adds a rule to consult a current web-practice reference when writing front-end code.
**Changelog v1.0:** First release: mobile-first rules, the unslop process, order of work, and seven UX laws as build rules.

---

## Part A — Web Build

### 1. Mobile first (required)

- Write the base CSS for a phone-width viewport (about 360–390 px). Add tablet and desktop layouts with `min-width` media queries only.
- Test at 360 px and 390 px before 768 px and desktop. No horizontal scroll at any width.
- Every page and every action must be fully usable on a phone: navigation, forms, tables (stack or scroll inside their own container), modals, dashboards.
- Touch targets at least 44 × 44 px; body text at least 16 px; inputs at 16 px so iOS does not zoom.
- Single-pane navigation on mobile for list/detail views, with an explicit back control.
- Images responsive (`max-width: 100%`, sensible `srcset` / lazy loading); the primary content and call to action visible without scrolling on a phone.
- Assume mid-range phones and mobile data: keep pages light.
- When writing HTML, CSS or client-side JavaScript, consult a current web-practice reference (for example the `modern-web-guidance` skill in `SKILLS-SETUP.md`) before relying on remembered patterns, because browser features change quickly. Where it disagrees with this standard, this standard wins; note the conflict in the delivery summary.

### 2. Run unslop on every build (required)

- Tool: `https://github.com/heydamir/unslop` — CC BY 4.0, by Damir Sokolovsky. Keep the credit. It is an agent skill, not an app.
- When: after the first working version of any UI, and again before delivery or deploy.
- Process:
  1. Render the screen and screenshot it.
  2. Audit against the skill's `signs.md`.
  3. Decide heavy / light / no slop.
  4. Write the five-line direction (product, character, world, moments, signature) and show the audit and direction to the user before editing.
  5. Fix in nine ordered passes: spacing, color, icons, copy, type, layout, details, visuals, motion.
  6. Re-render and check against the checklist.
  7. Report the direction and changes per pass.
- Light slop means polish mode: fix only what the audit found; keep palette, type, and layout.
- Brand precedence: the project's own brand or client identity wins. Where unslop disagrees with a brand decision (for example it calls gradient wordmarks or uppercase tracked labels slop), the brand decision stands and the conflict is noted in the report.
- Paid image generation: do not approve without asking. Skip the skill's story-video step.
- Mention in the delivery summary that unslop was run.

### 3. Order of work

1. Build mobile layout.
2. Add larger breakpoints.
3. Check every screen against Part B below.
4. Run unslop.
5. Re-check at 360 px, 768 px, and desktop.
6. Deliver.

### 4. Infrastructure changes

If a build adds or changes a domain, subdomain, DNS record, proxy server block, container, port, deploy path, or outside service, update the system's infrastructure documentation in the same session, and say so in the delivery summary — or say that nothing in hosting changed.

### 5. Error pages

Every hosted site needs a self-contained error page set (at least a `404.html`, no external calls, `noindex`, appropriate branding). Generate them from one source script rather than hand-editing HTML. Where a web app calls its API on the same domain under `/api/`, answer 502/503/504 with short JSON so the app can show its own message.

### 6. Changing text on a CMS-driven site

Before editing any text in a page's HTML, check whether it is a CMS block. An element marked as a content block has its HTML as only a default, overridden at runtime. Check the repo guide and the CMS seed data for the page, section, and block key. Change it in three places: the live CMS block, the seed file (a reseed would otherwise undo the edit), and the HTML default. Tell the user which of the three you changed, since the live block is saved in the database. Text outside the CMS goes live with the next deploy.

### 7. Demos and prototypes: brief first

A demo or prototype is never generated from a single prompt. Before any code, write a one-page brief, show it to the requester, and wait for a yes in chat. Reading it is not approval. Typo and bug fixes on an approved demo skip the brief.

- **Resolve vague words.** "App" is never accepted alone: ask whether it means a web app, a mobile app (shown as a phone-framed screen, since a demo has no build step and no backend) or both. Do the same for "system", "portal", "website" and "dashboard" when the meaning changes what you build.
- **The brief covers:** who asked and why, and whether a similar demo already exists; the platform; research on the industry and its usual workflows, with sources; the system definition (roles, modules and screens marked must-have or nice-to-have, the three to five flows to show working, what is simulated, what is out of scope); which views are included and which opens first (a mobile app opens on the phone-framed view); the visual identity; a sample-data plan including language and tone; delivery and checks; and an approval record (who, date, version).
- **List assumptions and open questions.** Anything the requester did not say is an assumption; ask about anything unknown before building.
- **Changes after approval.** A change to the platform, views or modules needs a new approval. The project owner may waive the brief for one named request; note the waiver in the delivery summary.

---

## Part B — UX: the seven laws

Check these when a screen is built and again before delivery. If a screen breaks a rule on purpose, give the reason in the delivery summary.

| Law | Rule |
|---|---|
| **Fitts's Law** — big, near targets are faster to hit | Touch targets at least 44 × 44 px on web and 48 × 48 dp on Android, with at least 8 px between them. Put the main action where the thumb reaches (bottom half on phones). Make destructive actions smaller and keep them away from the main action. |
| **Hick's Law** — more choices, slower decisions | Show only the choices the task needs; put advanced options behind "More" or settings. A form step asks for one thing. Default to the most common choice. |
| **Miller's Law** — people hold about 7 items at once | Group menus, settings, and fields into sections of no more than about 7. Split long numbers and codes into chunks. |
| **Jakob's Law** — people expect the app to work like apps they use | Follow the platform: Back always does something visible, a logo goes home, search and menu sit where expected, links look like links. No custom gestures without a visible button for the same action. When unsure how a control should behave, follow Material Design (Android and web) or Apple's Human Interface Guidelines (iOS). |
| **Von Restorff Effect** — the item that differs is remembered | One primary button per screen (the only filled, accent-colored one). Warnings and errors use a distinct color and an icon or text, never color alone. Highlighting more than one thing per screen cancels it out. |
| **Zeigarnik Effect** — unfinished tasks stay on the mind | Show what is left to set up ("2 steps left") and let the user return later. Save drafts so leaving costs nothing. Use for reminders, never to nag: show each reminder at most once per session and let the user hide it. |
| **Goal Gradient Effect** — people speed up near the finish | Multi-step flows show progress ("Step 3 of 4" or a bar). Count a step already done as progress where true. |

### Design review checklist

Review each new or changed screen against Nielsen's 10 usability heuristics (Nielsen Norman Group): system status is visible; words and order match the real world; users can undo and leave; consistency with the platform and the rest of the app; errors are prevented; options are visible rather than remembered; shortcuts for frequent users; nothing on screen that doesn't help; errors say what went wrong and how to fix it; help is easy to find. Note any failures in the delivery summary.

### Long lists next to an action

A card, panel or section that lists many items next to a button (plan features, what is included) shows the first **about 7** items (Hick's and Miller's laws) and puts the rest behind a "Show N more" control that says how many are hidden and becomes "Show less" when open. The button stays where it is, aligned across cards in a row, and never moves out of view because of the list. Use a native disclosure (`<details>`/`<summary>` on the web, or a button with `aria-expanded`), at least 44 px tall, so it works by keyboard and without JavaScript. Put the items people decide on first.

### WCAG 2.2 checks the tools miss

Automated accessibility checkers rarely catch these (WCAG 2.2, levels A and AA). Check them by hand:

- **Focus stays visible:** sticky headers, banners and toasts never cover the control that has keyboard focus.
- **No drag-only actions:** reordering, sliders and swipe actions also work with plain taps or clicks.
- **Help in one place:** help or contact links sit in the same place on every page.
- **Don't ask twice:** a multi-step flow fills in or offers what the user already entered.
- **Sign-in without memory tests:** password and code fields allow paste and password managers; no puzzles.

---

*End of standard.*
