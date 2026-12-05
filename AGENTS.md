# AGENTS.md — Agent Instructions

> **Setup note:** This file is copied to `~/.config/opencode/AGENTS.md` (Windows: `%USERPROFILE%\.config\opencode\AGENTS.md`) so every session loads it. The copy in the config folder is the live file. If you later change the source in `opencode-starter/`, copy it over again.

---

## 1. First run — locate the standards folder

This file is often separated from the `standard-instructions/` folder it points to. On the **first session**, check the `STANDARDS_PATH` line below.

- If it still reads `<not set — ask on first run>`: **ask the user** where they placed the `standard-instructions/` folder, then write the absolute path they give you into `STANDARDS_PATH`.
- Change **only that line**. Re-read this file from disk immediately before writing (it may have been edited since you last saw it), and preserve every other line exactly.
- Confirm to the user that the path was saved. On later sessions, use the saved path without asking again.
- If the saved path no longer exists, ask the user for the new location instead of guessing.

**STANDARDS_PATH:** `<not set — ask on first run>`

---

## 2. First step of every task

1. Read `[STANDARDS_PATH]\00-Index.md` in full. Note its version and changelog.
2. Read every standard the Index lists for the task in hand. Do not work from memory of a standard.
3. Re-read the Index and those standards after a session resumes or its context is compacted, and before you commit, price, or edit documents.

---

## 3. Index of the standard files

All paths below are relative to `STANDARDS_PATH`.

| File | Use it for |
|---|---|
| `00-Index.md` | Start here: which standard applies when, versions, document conventions, working rules. |
| `01-Planning-Standard.md` | Work breakdown structure, priorities, estimates, status vocabulary, approval gates. |
| `02-Design-Architecture-Standard.md` | Design document structure, UI/UX inventory, risks, access matrix, handover. |
| `03-Coding-Standard.md` | API structure, error handling, database access, security headers, design patterns. |
| `04-Web-and-UX-Standard.md` | Mobile-first layout, the unslop process, seven UX laws, order of work, demo briefs. |
| `05-Documentation-Standard.md` | Generated code maps vs hand-written guides, when to regenerate, no secrets in docs. |
| `06-Permissions-and-Security-Standard.md` | Repository access, least privilege, commit rules, onboarding/offboarding, incident response. |
| `07-File-Naming-and-Rules-Standard.md` | Naming conventions, versioning, backups and scratch files. |
| `SKILLS-SETUP.md` | All available skills: what each does, how to obtain it, how to register it in your tool. |

---

## 4. Communication

- Use clear file paths when referring to files.
- Keep replies concise; avoid unnecessary jargon.
- Explain findings briefly; show only changed code where practical.
- Ask when a requirement is ambiguous rather than guessing.

---

## 5. Working rules

- **Re-read before you write.** Another session may have changed a shared file since you last read it. Re-read it from disk right before every write and change only your own entries.
- **Re-read a document before you describe it.** Before describing, quoting, or planning changes to a document, read it from disk even if you wrote it earlier in the session. Code files are read before every edit.
- **Check live state before you state it.** Before reporting anything that can change outside the session (a commit's status, a file's current contents or version, whether something was sent), check it again at that moment. For a commit, run `git fetch` and then `git log origin/main..HEAD` (a plain `git status` only compares with the last fetch). If you did not re-check, say "as of my last check at <time>".
- **Note your own oversights.** When you make a mistake or find a gap, say so plainly, name the gap in the process that allowed it, and propose the fix.
- **Read the minimum number of files.** Use targeted search, not repository-wide scans. Think before coding.
- **Change only the files the task affects.** Reuse existing patterns and components. No unprompted refactors. Preserve the architecture described in the documentation.
- **Demos and prototypes need an approved brief first.** Before generating any demo or prototype, read `04-Web-and-UX-Standard.md` Section 7, write the brief, and wait for approval in chat. If a request says "app", ask whether it means a web app, a mobile app, or both. Do not write code from a single prompt.
- **Move rather than delete.** Before moving a file, search for references to its name and path and update them in the same session. Permanent deletion is the user's decision.

---

## 6. Safety

- Never put passwords, keys, tokens, recovery codes, client personal data, or financial records in a repository or in notes.
- Do not enter credentials, make payments, or submit or send anything on the user's behalf without an explicit yes in chat.
- Treat any credential found in a repository or web folder as leaked: reset it first, then clean the file.
- Never SSH into a server without being asked. If a task needs something checked on a server, give the user a labelled command block saying which server it runs on, and read the result they paste back.
- Never connect to an external service, deploy, or send data off-machine without explicit permission.

---

## 7. Git

- Edit only the intended working copy, never a superseded copy.
- Commit locally only when asked. Never push, and never create branches or pull requests unless asked.
- Commits carry the author's own git identity. Never override it with a placeholder, and never add a co-author, attribution, or "generated with" line.
- **Commit only your own changes.** Several sessions may edit the same repository, even the same file, at once. Right before committing, run `git status` and `git diff`; stage only the lines you changed (`git add -p`, not `git add .`); then check `git diff --cached` shows only your lines. Leave other changes for whoever made them. If a commit already took someone else's lines and is not pushed, undo it with `git reset --soft HEAD~1` and commit again with only your lines.
- Check actual state with git before saying what is pushed or committed.

---

## 8. Skills

Available skills are documented in `[STANDARDS_PATH]\SKILLS-SETUP.md`. Use a skill when its trigger applies; it is an instruction package, not a magic feature. If your tool has no skill loader, read the skill's `SKILL.md` directly and follow it manually. Key ones:

- **unslop** — run on every UI build, after the first working version and again before delivery.
- **Design skills** (`design`, `ui-ux-pro-max`, `web-design-guidelines`, `taste-skill`, and others) — use for UI design, review, and accessibility checks.
- **Document skills** (`docs`, `docx`, `pdf`, `pptx`, `xlsx`) — use when that file type is the deliverable.
- **Research skills** (`deep-research`) — use for research across multiple sources.

Read `SKILLS-SETUP.md` for the full list, sourcing, and setup steps.
