# pi-setup

Personal bootstrap repo for recreating my Pi coding-agent setup on a new machine.

## What this installs

- Pi CLI: `@earendil-works/pi-coding-agent`
- Optional CLI tools: `firecrawl-cli`
- Global Pi settings from `pi-settings.json`
- Pi packages from `packages.txt`
- Global skills from `skills.txt`
- Local Pi extensions from `extensions/`

Current local extension:

- `extensions/minimal-footer` — local fork of `@ogulcancelik/pi-minimal-footer` with Windows-safe git status handling.

## Install on Windows

```powershell
git clone https://github.com/loopasam/pi-setup.git
cd pi-setup
.\install.ps1
pi
```

## Install on macOS/Linux

```bash
git clone https://github.com/loopasam/pi-setup.git
cd pi-setup
chmod +x install.sh
./install.sh
pi
```

Then authenticate inside Pi:

```text
/login
```

## Files

```text
pi-setup/
├─ README.md
├─ install.ps1
├─ install.sh
├─ pi-settings.json
├─ packages.txt
├─ skills.txt
├─ package.json
└─ extensions/
   └─ minimal-footer/
```

## Do not commit

Do not commit credentials or machine-local session data:

```text
~/.pi/agent/auth.json
~/.pi/agent/sessions/
.env
```

`auth.json` contains API keys/OAuth tokens. Run `/login` on each machine instead.

## Optional Pi package install

This repo also has a `package.json` so the local extension can be installed as a Pi package:

```bash
pi install git:github.com/loopasam/pi-setup
```

For full machine setup, use `install.ps1` or `install.sh` instead.
