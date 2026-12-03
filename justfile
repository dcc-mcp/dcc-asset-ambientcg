# Unified VX + just toolchain entry point.

set shell := ["sh", "-cu"]
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

default:
    @vx just@1.58 --list

# Verify the pinned VX and just toolchain.
toolchain-ci:
    vx just@1.58 --version

# Run the same isolated checks locally and in CI.
test python_version="3.12.16":
    vx uv run --no-project --python "$(vx python@{{python_version}} -c 'import sys; print(sys.executable)')" --with dcc-mcp-core --with pyyaml python -m compileall -q skill tests
    vx uv run --no-project --python "$(vx python@{{python_version}} -c 'import sys; print(sys.executable)')" --with dcc-mcp-core --with pyyaml python tests/smoke_test.py
