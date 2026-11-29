# File Naming & Rules Standard

**Version:** 1.0
**Date:** Generated with opencode-starter
**Status:** Active. Applies to every file and folder created from now on.

**Changelog v1.0:** First release: two naming cases, character rules, versioning, backups and scratch files.

---

## 1. Existing files keep their names

Do not rename existing files — other documents, links, and the system reference those names. A new file added to an existing folder follows this standard even if its neighbors do not. Code files inside an existing repository follow that repository's convention instead.

---

## 2. Two cases

| Case | Use for | Pattern | Example |
|---|---|---|---|
| **Title-Kebab** | Documents people read: standards, notes, exports | Words in Title Case joined by hyphens | `Project-Scope-of-Work.md` |
| **lowercase-kebab** | Anything that becomes a URL, repository, or code asset: web images, scripts, subdomains, demo folders | All lowercase, joined by hyphens | `hero-dashboard.png`, `demo-pet-grooming` |

---

## 3. Character rules (both cases)

- Letters, digits, and hyphens only. **No spaces, underscores, ampersands, apostrophes, em dashes, or accented letters** — they break URLs, shell commands, and some sync tools. Write "and" instead of `&`. Exception: folders named after a person or client may use their name as written with spaces; files inside still follow these rules.
- Small words stay lowercase in Title-Kebab except at the start: `Scope-of-Work`, `Design-and-Architecture`.
- Acronyms stay uppercase: `API`, `URL`, `PDF`.
- No brand or owner prefix: the folder already says whose file it is.
- Dates are ISO: `YYYY-MM-DD`. Versions are `v` + number: `v1.2`.
- Keep names under about 60 characters.

---

## 4. Patterns by file type

| File type | Pattern | Example |
|---|---|---|
| Standard | `[Topic]-Standard.md` | `Developer-Withholding-Standard.md` |
| Internal note | `[Topic].md` | `Developer-Payment-System-Context.md` |
| Export sent to someone (.pdf, .docx, .pptx) | `[Name]-[Doc-Type]-v[X.Y].[ext]` | `Project-Quotation-v1.1.pdf` |
| Document continuing someone else's file | Same as an export; the original keeps its name | `Partner-Services-Agreement-v1.1.pdf` |
| Cleaned shared copy | `[Original-Name]-TeamShare.md` | `Project-Scope-of-Work-TeamShare.md` |
| Archive snapshot | `[Original-Name]-Archive-YYYY-MM-DD.md` | `Project-WBS-Archive-2026-11-03.md` |
| Backup before a change | `[Source-Folder]\[Original-Name]_backup_YYYYMMDD[b].ext` in the Backup folder | `Backups\Internals\Team-Register_backup_20261123.md` |
| Scratch / working files | prefix `tmp-`, kept in a scratch folder until done, then deleted | `tmp-trim-script.py` |

---

## 5. Versioning

- Markdown working documents carry their version in the header, not the filename. Update in place; archive only before a major restructure.
- **A working `.pptx` or `.docx` is one file, saved in place.** Do not make a new version file for each round of edits. Make a versioned copy only when it is sent or released, and move older copies to the backup folder.
- Exports carry the version in the filename, using the **full** version from the document header: header v1.3 → `…-v1.3.pdf`, never a shortened `v1`.
- Never use `final`, `new`, `copy`, or `latest` in a name — use the version number.

---

## 6. Backups and scratch files

- Backups of a file live in a `Backups\` folder under the same folder name as the original (`Backups\Documents\`, `Backups\Internals\`), never in the original's folder. This keeps indexes and import folders free of copies.
- Scratch scripts and screenshots go in a scratch folder such as `Claude outputs\scripts\` and are deleted when the work is done.
- **Working copies.** When a session copies a file elsewhere to edit it, the copy goes in the scratch folder, never in a product or project folder, and is removed once the edited file is back in place.
- **Backup names never overwrite.** If a backup with the same name already exists, add a suffix naming the session's work instead of replacing it.
- **Never leave scratch files in the Downloads root** (or equivalent user-facing inbox folder). That folder is for the user's own files. If strays appear, move them to the scratch folder and ask before touching anything that is not clearly scratch (credentials, recovery codes, and personal documents are never moved or opened by a session).
- **When scratch files are moved, update the paths inside them in the same session.** A script that reads or writes an old path keeps pointing there after the move. Search the moved files for the old path before saying the move is done.
- **A folder that a standard or index names stays even when empty.** Before moving a file, search for references to its name and path and update them in the same session. Move rather than delete, and list what was moved.

---

*End of standard.*
