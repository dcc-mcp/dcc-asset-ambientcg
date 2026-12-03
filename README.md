# DCC-MCP ambientCG Assets

<p align="center">
  <img src="docs/assets/dcc-asset-ambientcg.svg" alt="DCC-MCP · AMBIENTCG-ASSETS" width="600">
</p>

## Agent workflow

AI agents can use `dccmcp` for discovery and calls; the default local
profile may call an instance directly, while gateway routing is available.
IDE users may use the MCP endpoint. Prefer typed skills and tools over raw scripts.

### Install or update the CLI

`dccmcp` is the preferred control path for shell-capable agents.
The `dcc-mcp-cli` executable remains a compatibility alias. If `dccmcp` is
missing, even when an older `dcc-mcp-cli` exists, ask the user before
installing the latest official release:

```bash
# Linux/macOS
curl -fsSL https://raw.githubusercontent.com/dcc-mcp/dcc-mcp-core/main/scripts/install-cli.sh | sh

# Windows PowerShell
powershell -ExecutionPolicy Bypass -c "irm https://raw.githubusercontent.com/dcc-mcp/dcc-mcp-core/main/scripts/install-cli.ps1 | iex"
```

Keep an official build current through the release manifest:

```bash
dccmcp update check
dccmcp update
```

`update` checks, downloads, and stages the latest CLI. In CLI v0.23.3, a later
regular command such as `dccmcp list` can attempt to apply the staged update at
startup. `--version`, `--help`, `update inspect`, and `update discover` exit
before that path. `doctor` skips automatic update maintenance, as does
`--no-update-maintenance` even for `list`. This does not update a running
`dcc-mcp-server`; update that server in its own environment.

```bash
dccmcp dcc-types
dccmcp list
dccmcp search --query "<task>" --dcc-type <host>
# Follow the returned next_step before calling the selected tool.
dccmcp call <tool-slug> --json '{"key":"value"}'
```

`dcc-types` reports release-catalog support; `list` reports live sessions. If a
search returns a `next_step`, follow it to load a skill, describe the tool, or call it as directed. For post-task improvement,
route task calls with `--require-gateway --agent-session-id <task-id>`, then
query `dccmcp stats --range 24h --session-id <task-id>`. Direct local MCP
calls are not included in gateway statistics. Pass the bounded evidence to
the `review_skill_improvement` prompt from `dcc-mcp-skills-creator`.


![Workflow showcase](docs/images/dcc-asset-ambientcg-showcase.webp)

Search and download ambientCG assets.

This skill uses the public ambientCG API and stores downloaded archives on disk.
Downloads replace an existing archive with the same filename in `output_dir`,
although the download tool is currently marked non-destructive. Use a separate
directory for each same-name download or back up the existing file first.

## Install

```bash
dccmcp marketplace add dcc-mcp/dcc-asset-ambientcg
dccmcp marketplace install dcc-asset-ambientcg
```

## Tools

- `search_ambientcg_assets`
- `list_ambientcg_downloads`
- `download_ambientcg_asset`

## Development checks

Run `vx just@1.58 test` for the default Python 3.12.16 checks, or
`vx just@1.58 test 3.11.15` for the other CI version. The recipe uses
VX-managed Python and uv. Set `RUN_LIVE_API_SMOKE=true` to also query the
public ambientCG API; scheduled and manually dispatched CI runs do this once.
