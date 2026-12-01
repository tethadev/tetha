<p align="center"><img src="icon-192.png" width="96" alt="Tetha logo"></p>

<h1 align="center">Tetha</h1>
<p align="center"><b>One file. Every agent. One tether.</b><br>Open-source capability manager and MCP gateway for AI coding agents.</p>

<p align="center"><a href="https://tetha.dev">tetha.dev</a> · <a href="https://x.com/tethadev">@tethadev</a> · MIT License</p>

---

Declare skills, MCP servers, rules, hooks and policy once in `tetha.yaml`. Tetha locks them, writes native config for **Claude Code, Cursor, Codex, VS Code Copilot, Gemini CLI and Windsurf**, and serves only the tools your skills actually use through one local gateway.

## Install

```sh
# macOS / Linux
curl -fsSL https://tetha.dev/install | sh

# Windows (PowerShell)
irm https://tetha.dev/install.ps1 | iex

# npm
npm i -g https://tetha.dev/tetha-cli-latest.tgz
```

Requires Node.js 18.17 or newer. No account, no telemetry.

## Quick start

```sh
tetha init      # draft tetha.yaml from the agent configs you already have
tetha lock      # pin every skill to a commit and sha256
tetha doctor    # check secrets and test every server
tetha install   # write native config for every agent (with a backup)
tetha ui        # live dashboard on localhost:5912
```

## Features

- **One gateway** (`tetha mcp`): agents see only the tools your skills declare.
- **Policy**: deny lists and human approvals before a tool runs.
- **Context budget**: lazy-loads tool schemas so prompts stay small.
- **Lockfile** (`tetha.lock`): every skill pinned by commit and sha256.
- **Sanitizer**: blocks prompt injection, `curl | sh` and secret grabs in skills.
- **Secrets**: `${VAR}` placeholders, values kept in `~/.tetha/secrets.json` (0600).
- **Rollback**, **wrap mode** and a **skill registry**.

## Source

The CLI source is in [`tetha-cli-latest.tgz`](tetha-cli-latest.tgz) (plain JavaScript, zero dependencies). This repository also hosts the website at [tetha.dev](https://tetha.dev).

## License

MIT © Tetha contributors
