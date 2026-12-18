# Remote Access Setup

**Version:** 1.0
**Date:** Generated with opencode-starter
**Status:** Active. Reference for using OpenCode from a phone while it runs on your computer, over a private Tailscale network.

**Changelog v1.0:** First release. Tested with the OpenCode desktop app (version 2.5.1) on Windows and the OpenCode mobile app on Android. Commands and screens may differ in other versions, so check each step against your own screen.

---

## 1. What this does

OpenCode keeps working on your computer. The phone is only a window onto it: you read what the agent is doing, send a prompt, and approve or stop work. Nothing moves to the phone, and the phone needs no model account.

To connect, the phone needs a private road to the computer. We use Tailscale for that. Tailscale links your own devices into a private network (a "tailnet") that nobody else can enter. The OpenCode server is never opened to the internet.

You need:

- A computer that runs the OpenCode desktop app. It must be switched on and awake while you use the phone.
- A phone with the Tailscale app and an OpenCode mobile app. Check the store listing: more than one OpenCode app exists, and some are made by the community, not by the OpenCode team.
- One Tailscale account, signed in on both devices.

---

## Notes for the agent

- Offer this guide once, and only when the user asks about using OpenCode from a phone or away from the computer. Wait for a clear yes before going further.
- Do not run the steps for the user. They change Tailscale settings, and `pair` prints one-time links that must stay on the user's own screen. Give the commands as a labelled block and let the user run them.
- Never print or repeat a pairing link or password in the chat, and never suggest `pair --remote` or `tailscale funnel`.

---

## 2. One-time setup on the computer

Open **PowerShell** (type "PowerShell" in the Start menu). Each block below is complete: paste it, press Enter, and read the result before the next block.

**Step 1: Find the OpenCode command.** The desktop app includes the command-line tool. Store its location in a short name so later steps are easier to read:

```powershell
$oc = "$env:LOCALAPPDATA\Programs\ai.opencode.desktop\resources\opencode-cli.exe"
& $oc --version
```

A version number such as `opencode v2.5.1` means it worked. If you get "cannot find path", the app is installed somewhere else: search your computer for `opencode-cli.exe` and put that location after `$oc = `.

**Step 2: Find out where the server is listening.**

```powershell
& $oc service status
```

It prints one address, for example `http://127.0.0.1:28894`. The number after the last colon is the **port** (here `28894`). `127.0.0.1` means "this computer only", which is what we want. Leave that as it is.

**Step 3: Install Tailscale** on the computer and on the phone, and sign in to the same account on both. In the Tailscale admin page (the link is in the Tailscale app menu), make sure **MagicDNS** and **HTTPS certificates** are switched on. The private web address in the next step needs both.

**Step 4: Publish the server to your tailnet only.** Replace `28894` with your port from Step 2:

```powershell
tailscale serve --bg 28894
tailscale serve status
```

The second command prints an address that looks like `https://your-computer.your-tailnet.ts.net`, followed by "(tailnet only)". Write it down. "Tailnet only" means that only your own signed-in devices can reach it. If Tailscale prints a link and asks you to enable HTTPS, open the link, accept, and run the first command again.

---

## 3. Pair the phone

1. On the phone, open the Tailscale app and make sure it shows **Connected**. This is the most common reason a first attempt fails.
2. On the computer, run this with your own address from Step 4. **Keep the result on your own screen**: it prints one-time links that give access to your coding agent.

```powershell
& $oc pair --url https://your-computer.your-tailnet.ts.net
```

3. Copy the link it prints to the phone (for example, send it to yourself in a private note), open the OpenCode mobile app, choose **Add Server**, paste it into **Pairing link**, and tap **Connect**.

The `--url` part matters: it makes the link use your private address, not a local one that the phone cannot reach.

**If you have no pairing link:** in the app choose **Enter a Server Address**. Type your address from Step 4, keep the username `opencode`, and get the password by running `& $oc service get password` on the computer. Type the password on the phone yourself.

---

## 4. Check that it works

- The server appears in the app and shows your existing sessions.
- Send a short prompt from the phone. It appears in the desktop app, and the answer comes back to the phone.
- Turn off the phone's Tailscale and try again. The connection should fail. This proves the server is not open to everyone.

---

## 5. Safety rules

- **Never use `pair --remote` or `tailscale funnel`.** Both open the server to the whole internet. Tailscale Serve is enough.
- **Keep the pairing link and the password private.** Do not paste them into chats, tickets, documents or screenshots. Run `pair` again if a link was exposed.
- **If the phone is lost,** remove it in the Tailscale admin page, and replace the server password: `& $oc service set password "a-new-long-secret"` (type your own long secret).
- **Do not make the server listen on all addresses** (`--hostname 0.0.0.0`) for this set-up. It is not needed, and it would let other devices on the same Wi-Fi try the password.
- The agent still asks you before risky actions. Read each request on the phone as carefully as you would on the computer.

---

## 6. If it does not work

| Symptom | Likely cause and fix |
|---|---|
| The app cannot reach the server | The phone's Tailscale is off or not signed in. Open it and wait for **Connected**. |
| It worked, then stopped | The computer went to sleep or was switched off. Wake it and try again. |
| "Unauthorized" or code 401 | Wrong password, or the link was already used. Run the `pair` command again for a fresh link. |
| The address does not open at all | `tailscale serve status` shows nothing: run Step 4 again. Check that the port still matches `service status`, because it can change after an update. |
| `pair` prints a local address | You left out `--url`. Add it with your private address. |

---

## 7. Turning it off

```powershell
tailscale serve reset
```

This removes the published address. The server stays local to the computer, as before, and the phone can no longer reach it.
