# Standards Index

**Version:** 1.10
**Date:** Generated with opencode-starter
**Status:** Active. Start here. Lists every standard, the order they apply in, canonical paths, and document conventions.

**Changelog v1.10:** Web & UX Standard is now v1.4, and a working rule says an improvement made on one screen is applied everywhere the same pattern appears.
**Changelog v1.9:** Adds `REMOTE-ACCESS.md` (Stage 9): using OpenCode from a phone over a private Tailscale network, with the safety rules, and a working rule that the agent offers it once and only when asked.
**Changelog v1.8:** Web & UX Standard is now v1.3 (design-review checklist, platform guidelines, five WCAG 2.2 checks).
**Changelog v1.7:** Web & UX Standard is now v1.2 (Section 7: demos and prototypes start with an approved brief).
**Changelog v1.6:** The "check live state" rule now says how to check a push: fetch, then compare the branch with its remote.
**Changelog v1.5:** Design & Architecture Standard is now v1.2 (visual references must match the design system).
**Changelog v1.4:** Design & Architecture Standard is now v1.1 (plan freshness check).
**Changelog v1.3:** Skills Setup is now v1.2 (adds optional `chrome-extensions`, installed alongside `modern-web-guidance`).
**Changelog v1.2:** Web & UX Standard is now v1.1 (consult a web-practice reference), Permissions & Security Standard is v1.1 (code audit before go-live), and Skills Setup is v1.1 (two skills added).
**Changelog v1.1:** Adds Section 5, Provenance & Maintenance: how this generic set relates to the internal source, the port-not-mirror rule, and the leak-check gate.
**Changelog v1.0:** First release: planning, design & architecture, coding, web & UX, documentation, permissions & security, file naming, and skills setup.

---

## 1. Purpose

These standards give an agent a consistent way to plan, document, code, secure, and maintain work. They are generic: no product, company, client, pricing, or infrastructure specifics. Adapt them to your own project once you have one.

This index is the single entry point. When a standard's version changes, update Section 2 below.

---

## 2. Lifecycle — Which Standard Applies When

| # | Stage | Standard |
|---|---|---|
| 1 | Planning a project or a change | `01-Planning-Standard.md` |
| 2 | Writing a design / architecture document | `02-Design-Architecture-Standard.md` |
| 3 | Backend / API code | `03-Coding-Standard.md` |
| 4 | Any website, portal, or app screen (web or mobile) | `04-Web-and-UX-Standard.md` |
| 5 | Keeping system documentation current | `05-Documentation-Standard.md` |
| 6 | Repositories, access, security, incidents | `06-Permissions-and-Security-Standard.md` |
| 7 | Naming any new file or folder | `07-File-Naming-and-Rules-Standard.md` |
| 8 | Finding, obtaining, and registering skills | `SKILLS-SETUP.md` |
| 9 | Using OpenCode from a phone over Tailscale | `REMOTE-ACCESS.md` |

Stages are not a strict sequence: a single task often touches several standards. The agent reads the ones that apply.

---

## 3. Document Conventions

- **Header:** each standard carries `Version`, `Date`, and `Status`, then only the latest changelog line. Older changelogs go in a "Changelog (older versions)" section at the end of the file.
- **Versioning:** bump the version on every substantive change, and update Section 2 of this index when a standard's version changes.
- **Consistency:** keep the same structure across projects so anyone can navigate any document the same way.
- **Facts only:** state what can be checked in code, a document, or a live system. Mark anything planned or unverified as such.
- **No secrets:** never put credentials, tokens, keys, or personal data in a document. List environment variables by name only.

---

## 4. Working Rules for Every Session

- **Re-read before you write.** Another session may have changed a shared file since you last read it. Re-read it from disk right before every write and change only your own entries.
- **Re-read a document before you describe it.** Before describing, quoting, or planning changes to a document, read it from disk even if you wrote it earlier in the session. Code files are read before every edit.
- **Check live state before you state it.** Before reporting anything that can change outside the session, check it again at that moment. For a commit, run `git fetch` and then `git log origin/main..HEAD` (a plain `git status` only compares with the last fetch). If you did not re-check, say "as of my last check at <time>".
- **Resumed or compacted sessions.** After a session resumes or its context is compacted, re-read this Index and the standards for the task in hand before committing or editing documents. A summary of earlier work does not carry the current rules.
- **Note your own oversights.** When you notice a mistake of your own or a gap in the process, say so plainly and propose a fix so it does not happen again.
- **Apply an improvement everywhere it applies.** When a layout, control or behaviour is improved on one screen, apply it to every screen with the same pattern, and say where it was and was not applied.
- **Read the minimum number of files.** Use targeted search, not repository-wide scans.
- **Move rather than delete.** Search for references before moving a file, update them in the same session, and list what was moved.
- **Ask when ambiguous.** Do not guess at a requirement that materially changes the result.
- **Offer phone access once, only when asked about it.** When the user says they want to follow or approve work from their phone or away from their computer, mention `REMOTE-ACCESS.md` once and wait for a yes. Never start the setup unprompted, and never run its steps for the user: they change network settings and print pairing links that must stay on the user's own screen.

---

## 5. Provenance & Maintenance

These files are a **distilled, generic** version of a private internal standard set. They intentionally omit all company, client, pricing, personal, and infrastructure specifics so the set can be shared or published safely.

- **Not a mirror.** Never copy internal text verbatim into this set. Port the *idea* into your own words and strip every specific. The generic version is a curated subset, not a duplicate.
- **When to port.** When an internal standard gets a change that is genuinely generic — a new coding pattern, a UX correction, a security fix, a naming rule — add it to the matching file here in plain, unowned language.
- **Version bumps.** Bump the file's version and add a changelog line for any substantive change. Update Section 2 of this index when a standard's version changes.
- **Leak-check gate.** Before every commit or release, run the forbidden-term check so no internal name, path, client, or pricing detail can slip in:
  - On Windows PowerShell: `powershell -File scripts/check-forbidden-terms.ps1`
  - On PowerShell 7+: `pwsh -File scripts/check-forbidden-terms.ps1`
  - It exits non-zero and lists every hit. Nothing is committed or published until it passes.
- **Separate repo.** This set lives in its own repository, apart from the internal source. That separation is deliberate: it keeps private internal standards and shareable starter files from ever mixing.

---

*End of index.*
