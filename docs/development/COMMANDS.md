# Common commands

Run from the repository root. Use separate terminals for long-running services.

| Purpose | Command |
| --- | --- |
| Start API on port 8000 | `./run backend` |
| Start website | `./run web` |
| Start learner app | `./run mobile -d DEVICE_ID` |
| Start review server locally | `./run mcp --local-only` |
| Check navigation, brand and script tests | `make check` |
| Test Flutter | `(cd mobile && flutter test --no-pub)` |
| Test API | `(cd backend && .venv/bin/python -m pytest -q)` |
| Check web | `(cd web && pnpm typecheck && pnpm test)` |
| Test review tool | `(cd tools/mcp-code-review && .venv/bin/python -m pytest -q)` |
| Verify local JLPT snapshot | `python3 archive/verify.py` |

The plain `make mcp` and `./run mcp` commands can start a public tunnel. Use the local flag above for development. Review-tool tests use bubblewrap on Linux.

See the [script guide](../../scripts/README.md) for GED checks and the [setup guide](SETUP.md) for dependencies.
