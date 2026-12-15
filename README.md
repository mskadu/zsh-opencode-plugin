# opencode plugin

Zsh plugin for the [opencode](https://opencode.ai) AI coding agent.
Compatible with [oh‑my‑zsh](https://github.com/ohmyzsh/ohmyzsh).

## Prerequisites

- **opencode CLI** — install with `npm install -g opencode-ai`, or follow the
  [install guide](https://opencode.ai/docs). The plugin does nothing without
  the `opencode` command on your `$PATH`.
- **zsh 5.1+** — any modern zsh works. No oh‑my‑zsh dependency for the
  standalone path, but `$ZSH_CACHE_DIR` must be set if you want completions
  (oh‑my‑zsh sets this automatically; for standalone shells the plugin falls
  back to `$HOME/.cache/zsh`).

## Version Support

The plugin automatically detects whether you're running opencode v1 or v2 and
adjusts the available aliases accordingly. Both versions are fully supported:

- **v2.x** — all core commands, plus new `mini`, `service`, and `pair` aliases
- **v1.x** — legacy aliases for `web`, `attach`, `github`, `db`, and other
  v1-only features

## Enable

### Oh‑my‑zsh

Add `opencode` to your plugins array in `.zshrc`:

```zsh
plugins=(... opencode)
```

### Standalone (source directly)

Clone the repo and source the plugin file from `.zshrc`:

```zsh
source /path/to/opencode.plugin.zsh
```

## Quick start

| If you want to...                | Type this          |
| -------------------------------- | ------------------ |
| Launch opencode in this project  | `oc`               |
| Pick up where you left off       | `occ`              |
| Ask a quick question, no TUI     | `ocr "question"`   |
| Start minimal TUI (v2)           | `ocmin`            |
| Check your usage and costs       | `ocst`             |
| Upgrade to the latest version    | `ocup`             |

## Aliases

All aliases use the `oc` prefix. The scheme helps you guess them:

| After `oc` | What it means                     | Examples                              |
| ---------- | --------------------------------- | ------------------------------------- |
| 1 letter   | Flag name                         | `ocm` = `--model`, `ocp` = `--prompt` |
| 2 letters  | Subcommand                        | `ocr` = run, `ocmo` = models          |
| 3+ letters | Subcommand + flag or subcommand   | `ocmor` = models `--refresh`          |
| Natural    | Common verb from other tools      | `oclogin` / `oclogout`                |

Prefix `oc` runs `opencode` (the TUI). Add `c` for `--continue` to resume
where you left off: `occ`, `ocrc`.

### Core TUI

| Alias    | Command                                       | Version | Description                      |
| -------- | --------------------------------------------- | ------- | -------------------------------- |
| `oc`     | `opencode`                                    | both    | Launch TUI                       |
| `occ`    | `opencode --continue`                         | both    | Continue last session            |
| `ocfc`   | v2: `opencode run --fork --continue`          | both    | Fork last session                |
|          | v1: `opencode --fork --continue`              |         |                                  |
| `ocm`    | v2: `opencode run --model`                    | both    | Launch with a specific model     |
|          | v1: `opencode --model`                        |         |                                  |
| `ocp`    | `opencode --prompt`                           | both    | Launch with an initial prompt    |
| `ocpu`   | `opencode --pure`                             | v1      | Launch without plugins           |
| `ocmin`  | `opencode mini`                               | v2      | Start minimal interactive TUI    |
| `ocminc` | `opencode mini --continue`                    | v2      | Continue in minimal TUI          |

### Run (non-interactive)

| Alias    | Command                                       | Version | Description                      |
| -------- | --------------------------------------------- | ------- | -------------------------------- |
| `ocr`    | `opencode run`                                | both    | Run non-interactive              |
| `ocrc`   | `opencode run --continue`                     | both    | Continue in run mode             |
| `ocrs`   | `opencode run --share`                        | v1      | Run and share the session        |
| `ocrj`   | `opencode run --format json`                  | both    | Run with JSON output             |
| `ocrf`   | `opencode run --file`                         | both    | Run with files attached          |
| `ocra`   | `opencode run --attach`                       | v1      | Run attached to a server         |
| `ocrq`   | `opencode run --dangerously-skip-permissions` | both    | Quick run (skip permission asks) |

### Server

| Alias    | Command                                       | Version | Description                      |
| -------- | --------------------------------------------- | ------- | -------------------------------- |
| `ocs`    | `opencode serve`                              | both    | Start headless server            |
| `ocw`    | `opencode web`                                | v1      | Start server with web UI         |
| `oca`    | `opencode attach`                             | v1      | Attach TUI to running server     |
| `ocacp`  | `opencode acp`                                | both    | Start ACP server                 |
| `ocss`   | `opencode service start`                      | v2      | Start background service         |
| `ocshr`  | `opencode service stop`                       | v2      | Stop background service          |
| `ocsr`   | `opencode service restart`                    | v2      | Restart background service       |
| `ocstt`  | `opencode service status`                     | v2      | Show service status              |
| `ocpair` | `opencode pair`                               | v2      | Generate pairing links           |
| `ocpairr`| `opencode pair --remote`                      | v2      | Generate remote pairing links    |

### Auth

| Alias     | Command                          | Version | Description                      |
| --------- | -------------------------------- | ------- | -------------------------------- |
| `ocau`    | `opencode auth`                  | both    | Manage credentials               |
| `oclogin` | `opencode auth login`            | both    | Log in to a provider             |
| `ocaul`   | `opencode auth list`             | both    | List authenticated providers     |
| `oclogout`| `opencode auth logout`           | both    | Log out of a provider            |

### Models

| Alias   | Command                       | Version | Description               |
| ------- | ----------------------------- | ------- | ------------------------- |
| `ocmo`  | `opencode models`             | both    | List available models     |
| `ocmor` | `opencode models --refresh`   | v1      | Refresh models cache      |
| `ocmov` | `opencode models --verbose`   | v1      | List models with metadata |

### MCP

| Alias   | Command                  | Version | Description                 |
| ------- | ------------------------ | ------- | --------------------------- |
| `ocmc`  | `opencode mcp`           | both    | Manage MCP servers          |
| `ocmca` | `opencode mcp add`       | both    | Add an MCP server           |
| `ocmcl` | `opencode mcp list`      | both    | List MCP servers            |
| `ocmcau`| `opencode mcp auth`      | both    | Authenticate with an MCP    |
| `ocmclo`| `opencode mcp logout`    | both    | Remove MCP credentials      |
| `ocmcd` | `opencode mcp debug`     | v1      | Debug MCP connection issues |

### Agents

| Alias  | Command                                  | Version | Description           |
| ------ | ---------------------------------------- | ------- | --------------------- |
| `ocag` | v2: `opencode debug agents`              | both    | List agents           |
|        | v1: `opencode agent`                     |         |                       |
| `ocagl`| `opencode agent list`                    | v1      | List agents           |
| `ocagc`| `opencode agent create`                  | v1      | Create a new agent    |

### Sessions

| Alias  | Command                    | Version | Description        |
| ------ | -------------------------- | ------- | ------------------ |
| `ocse` | `opencode session`         | both    | Manage sessions    |
| `ocsel`| `opencode session list`    | both    | List sessions      |
| `ocsed`| `opencode session delete`  | both    | Delete a session   |

### Stats

| Alias  | Command                  | Version | Description                     |
| ------ | ------------------------ | ------- | ------------------------------- |
| `ocst` | `opencode stats`         | both    | Show usage statistics           |
| `ocstm`| `opencode stats --models`| both    | Show per-model usage breakdown  |

### Export / Import

| Alias | Command                              | Version | Description               |
| ----- | ------------------------------------ | ------- | ------------------------- |
| `ocex`| v2: `opencode session export`        | both    | Export session data       |
|       | v1: `opencode export`                |         |                           |
| `ocim`| v2: `opencode session import`        | both    | Import session            |
|       | v1: `opencode import`                |         |                           |

### GitHub (v1 only)

| Alias  | Command                    | Version | Description              |
| ------ | -------------------------- | ------- | ------------------------ |
| `ocgh` | `opencode github`          | v1      | Manage GitHub agent      |
| `ocghi`| `opencode github install`  | v1      | Install GitHub agent     |
| `ocghr`| `opencode github run`      | v1      | Run GitHub agent         |
| `ocpr` | `opencode pr`              | v1      | Fetch PR and run         |

### Plugins

| Alias   | Command                       | Version | Description           |
| ------- | ----------------------------- | ------- | --------------------- |
| `ocpl`  | `opencode plugin`             | both    | Manage plugins        |
| `ocplug`| `opencode plug`               | v1      | Shorthand for plugin  |
| `ocplg` | `opencode plugin --global`    | v1      | Install plugin globally|

### Debug / Database

| Alias  | Command                              | Version | Description               |
| ------ | ------------------------------------ | ------- | ------------------------- |
| `ocdbg`| `opencode debug`                     | both    | Debugging and troubleshooting |
| `ocdb` | `opencode db`                        | v1      | Database utilities        |
| `ocdbp`| v2: `opencode debug paths`           | both    | Print database file path  |
|        | v1: `opencode db path`               |         |                           |
| `ocdbm`| `opencode db migrate`                | v1      | Migrate JSON to SQLite    |

### Maintenance

| Alias  | Command                   | Version | Description                    |
| ------ | ------------------------- | ------- | ------------------------------ |
| `ocup` | `opencode upgrade`        | both    | Upgrade opencode               |
| `ocun` | `opencode uninstall`      | both    | Uninstall opencode             |
| `occom`| `opencode completion`     | both    | Print shell completion script  |

## Examples

```zsh
# Start or continue a session in the current project
oc

# Continue where you left off
occ

# Ask a one-shot question without entering the TUI
ocr "What does this function do?"

# List available models from all configured providers
ocmo

# Run with JSON output, useful for scripting
ocrj "Check for security issues" > audit.json

# Start minimal TUI for quick tasks (v2)
ocmin

# Show token usage and cost
ocst

# Install a plugin
ocpl opencode-model-scout

# Generate pairing link for browser/app (v2)
ocpair

# Generate remote pairing link (v2)
ocpairr
```

## Completion

On the first shell startup after enabling this plugin, the completion script is
generated in the background and cached to
`$ZSH_CACHE_DIR/completions/_opencode`. The plugin automatically uses the
correct command for your version:

- **v2**: `opencode --completions zsh`
- **v1**: `opencode completion zsh`

After that, tab-completion works for all opencode commands and flags.

If completions are missing or outdated, regenerate them manually:

```zsh
# v2
opencode --completions zsh > "$ZSH_CACHE_DIR/completions/_opencode"

# v1
opencode completion zsh > "$ZSH_CACHE_DIR/completions/_opencode"
```