# opencode-starter

A generic, drop-in instruction set for an AI coding agent. It covers planning, design, coding, web and UX, documentation, permissions and security, and file naming — plus a guide for setting up skills. There is nothing product, company, or client-specific in it, so it is safe to copy, adapt, and share.

---

## What's in the box

| Path | What it is | Where it goes |
|---|---|---|
| `AGENTS.md` | The entry point every session reads; it loads the standards | Copy to your OpenCode global config folder: `~/.config/opencode/AGENTS.md` (Windows: `%USERPROFILE%\.config\opencode\AGENTS.md`) |
| `standard-instructions/` | The ten standard files (index, seven standards, skills setup, remote access) | Keep anywhere on disk; the agent saves its absolute path as `STANDARDS_PATH` on first run |
| `standard-instructions/SKILLS-SETUP.md` | How to obtain, register, and use skills | Read in place |
| `scripts/check-forbidden-terms.ps1` | A gate that scans for leaked internal terms before a commit | Run from the repo root |

---

## Quick start

1. **Copy `AGENTS.md` into your OpenCode config folder.**
   - Windows: press **Win + R**, paste `%USERPROFILE%\.config\opencode`, press Enter. If the folder does not exist yet, first run Win + R → `%USERPROFILE%`, then create `.config\opencode` (or launch OpenCode once so it creates its config folder). Copy `AGENTS.md` into it.
   - macOS / Linux: copy it to `~/.config/opencode/AGENTS.md` (create the folder if needed).
2. **Keep `standard-instructions/` wherever you like** — for example `~/opencode-starter/standard-instructions/`.
3. **First session:** the agent notices `STANDARDS_PATH` is unset, asks where that folder is, and saves the absolute path into the line in your config copy. You can also edit that line by hand.
4. **Set up skills:** follow `standard-instructions/SKILLS-SETUP.md`.
5. **Verify:** ask the agent to read `00-Index.md`. If it finds it, the path is set correctly.

---

## How it works

- `AGENTS.md` holds a single `STANDARDS_PATH` line. Until it is set, every session starts by asking where the standards live, then saves the answer.
- The **copy in your config folder is the live file**. The `opencode-starter/AGENTS.md` here is only the source — re-copy it if you change it later.
- The ten standard files are read on demand: the agent reads `00-Index.md` first, then only the standards the task needs.

---

## What each standard covers

| File | What it covers | Use it when |
|---|---|---|
| `00-Index.md` | The map: which standard applies to which stage, document conventions, and the working rules every session follows | Always first; also to see the version and changelog |
| `01-Planning-Standard.md` | How to break work into milestones and tasks: priorities, estimates, status values, verifying "done", and the approval gate before building | Starting or tracking a project |
| `02-Design-Architecture-Standard.md` | What a design document contains: document order, per-role screen inventory, user flows, risks, access matrix, out-of-scope list, handover | Before writing code for a new feature or system |
| `03-Coding-Standard.md` | Backend and API conventions: project layout, error handling, database access and paging, env config, CORS, uploads, security, dependencies, design patterns, deploy | Writing or reviewing backend code |
| `04-Web-and-UX-Standard.md` | Mobile-first layout, the unslop process, seven UX laws, order of work, error pages, editing CMS text | Building or reviewing any web or mobile screen |
| `05-Documentation-Standard.md` | Generated code maps versus hand-written guides, when and how to update them, safe scripted editing | After changing routes, tables, jobs, env vars, or pages |
| `06-Permissions-and-Security-Standard.md` | Repository access, least privilege, commit identity, onboarding and offboarding, access register, incident and vulnerability response | Managing people, access, or a security event |
| `07-File-Naming-and-Rules-Standard.md` | Naming conventions, character rules, versioning, backups and scratch files | Creating or naming any file or folder |
| `SKILLS-SETUP.md` | All available skills: what each does, where to get it, how to register it, and a setup checklist | Setting up or adding agent skills |
| `REMOTE-ACCESS.md` | Reaching OpenCode on your computer from a phone over a private Tailscale network, with safety rules and fixes | Wanting to supervise the agent away from your desk |

---

## Maintaining your copy

- The **config copy is live**; the source in this folder is a snapshot. After changing `AGENTS.md`, copy it to your config folder again.
- If you maintain this set for others: port generic ideas into the standards in your own words rather than copying internal text, then run the leak check before committing:
  - Windows PowerShell: `powershell -File scripts/check-forbidden-terms.ps1`
  - PowerShell 7+: `pwsh -File scripts/check-forbidden-terms.ps1`
- Bump a file's version and add a changelog line for any substantive change, and update Section 2 of `00-Index.md` when a standard's version changes.

---

## Credits and license

- The text in this set is offered under **CC BY 4.0**.
- The **unslop** process referenced in the Web & UX Standard is by **Damir Sokolovsky**, licensed **CC BY 4.0** — see `https://github.com/heydamir/unslop`. Keep the credit.
