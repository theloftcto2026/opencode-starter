# Design & Architecture Standard

**Version:** 1.2
**Date:** Generated with opencode-starter
**Status:** Active. Reference for every design & architecture document.

**Changelog v1.2:** Section 1 adds that visual references must match the design system.
**Changelog v1.1:** Section 2 adds a plan freshness check before building from an older plan.
**Changelog v1.0:** First release: document structure, UI/UX inventory, approval gate, required additions, right-sized security, handover.

---

## 1. Structure and rules

Use this structure on every project so anyone can navigate any document the same way:

**Executive Summary → UI/UX Design → System Architecture (diagram) → Tech Stack → Database Schema → API Design → Frontend Architecture → Security → Deployment → Development Phases → Risks**

### UI/UX Design must be substantive

This section is the design work itself, not a stack mention. "Frontend Architecture" covers technical implementation and is not a substitute. Include:

- **Screen/page inventory per role** — every distinct screen a role (admin, staff, end-user) sees, with each role's primary device. Design each role's screens for that device first: customer-facing and field screens are mobile-first by default; data-heavy back-office screens may be desktop-first but must still work at phone width.
- **Key user flows** — step-by-step walkthroughs of primary tasks, not a feature list.
- **Layout descriptions per key screen** — wireframe-level text describing structure and hierarchy. Link real wireframes or design files if they exist.
- **Design system basics** — palette, typography, spacing, and component conventions with an intentional, non-templated direction. Default the palette to colors from the client's or product's existing brand assets where available; otherwise state a neutral default and flag it as provisional.
  - **Visual references must match the design system.** Any mockup, demo or preview built from the design document, including one styled after a reference site or another brand, must use its palette, typography and components before delivery. The design document wins by default. If the look is changed on purpose, update the document and its version first (re-approve it if it was approved), then rebuild the visuals.
- **Iconography** — use SVG icon sets (for example Lucide or Heroicons), never emojis, in any user-facing UI.
- **Responsive and accessibility considerations** — target breakpoints and requirements of the actual user base (low-end devices, connectivity, assistive technology).

### Other rules

- **Choose the language and database per project, not by habit.** State each choice, the criteria that applied (or "default"), and expected load in the Tech Stack section.
- **Name the design patterns used, and why.** Default to a simple structure; add a pattern only when its trigger applies, and say which known change it prepares for.
- **Real-time features default to polling**, not WebSockets. Justify a WebSocket or message-bus layer only when volume or latency genuinely demands it.
- **Multi-entity data models** (multi-branch or multi-company) use a shared core schema with an `entity_id` scoping column, not duplicated tables. If staff belong to more than one entity, use a join table.
- **Before designing a novel system, check for an existing proven pattern.** It confirms the architecture and surfaces platform constraints before they are found mid-build.
- **Every quoted scope or option needs its own matching design document** if it has its own price or deliverable.

---

## 2. Pre-build approval gate

No development starts until the design document and the plan are approved by the named decision-maker. Include an approval record in the header: approver, date, and version of each document approved.

- Approval attaches to a specific version; a later revision needs re-approval before affected work continues.
- Changes after approval are a change request: update the design and plan, and if scope or cost moves, reissue the affected estimate or quote. Do not absorb changes silently mid-build.
- The approved design, plan, and any estimate or quote must agree before the gate is passed.
- If asked to start building before the gate is passed, flag it rather than proceeding.
- **Plan freshness check.** Before building from a plan that predates the current index version, re-read the index and the standards that apply to the build, then update the plan's "standards read" line with each standard and its version. List anything in the plan that now conflicts with a newer standard and settle it first. If this changes an approved plan, it needs re-approval as above.

---

## 3. Required additions

- **Acceptance criteria per module** (Development Phases): what "done" looks like in observable terms, not "module complete".
- **Out-of-scope list** (Executive Summary): what the project explicitly does not include. Must not contradict any other document's scope.
- **Error and dead-end paths** (UI/UX Design, Key user flows): failed submission, expired session, insufficient permission, empty state, and where the user lands in each case.
- **Access matrix** (Database Schema / Security): a role × data-table grid stating who can view, create, edit, and delete each kind of record, written so a non-technical reader can sign it. Mandatory for any system storing personal data. For multi-entity projects, state entity scoping per role.
- **Per-phase sign-off** (Development Phases): what each phase delivers and what is signed off before the next starts. Phases map to plan milestones.
- **Handover** (Deployment): who owns the domain, hosting, repository, and credentials at completion, and how they are transferred.
- **Security and privacy risks** (Risks): three to six lines naming the main risks and how the design addresses each.

---

## 4. Right-sized security

Include always: encryption in transit, regular tested backups, personal-data masking in logs, and admin action audit logging.

Defer until real user or data volume justifies it — and state plainly why it is deferred and what triggers adding it back: stronger token signing, malware file scanning, full audit-trail systems, distributed rate limiting. Do not omit silently.

Flag any system handling sensitive data (health, financial, minors' records) in the Security section, since it drives the access matrix and any compliance review.

---

*End of standard.*
