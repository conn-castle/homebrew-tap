# Conn Castle Homebrew Tap

Official Homebrew tap for [Conn Castle](https://github.com/conn-castle) projects.

## Formulae

| Formula | Description |
|---------|-------------|
| `agent-layer` | Unified instructions, tools, and MCP servers for AI coding agents |

## Agent Access and Agent Outbox

Each CLI switches from a Cask to a Formula with its first compatible signed
release. The release PR adds the Formula and removes its Cask together.
The Formula installs the vendor binary from a checksummed release archive.

To move an existing Cask install, run:

```bash
brew update
brew uninstall --cask agent-access
brew install conn-castle/tap/agent-access
```

Substitute `agent-outbox` for Outbox. Omit `--zap` to retain configuration
and credentials. `brew update` installs the Formula on its own only if you
already trust it or the tap (`brew trust conn-castle/tap`); these commands
work either way.

## Installation

```bash
brew install conn-castle/tap/agent-layer
```

Or tap first, then install:

```bash
brew tap conn-castle/tap
brew install agent-layer
```

## Agent Layer

Agent Layer keeps AI-assisted development consistent across tools by generating each client's required config from one repo-local source of truth.

**Supported clients:** Gemini CLI, Claude Code CLI, VS Code / Copilot Chat, Codex CLI, Codex VS Code extension, Antigravity

### Quick Start

```bash
# Initialize a repo
cd /path/to/repo
al init

# Run an agent
al gemini
```

For full documentation, see the [Agent Layer repository](https://github.com/conn-castle/agent-layer).

## Updating

```bash
brew upgrade conn-castle/tap/agent-layer
```

## License

See individual formula repositories for license information.
