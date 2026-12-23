# Local setup

Run the commands from the repository root. Install only the tools for the component you need. Check [CI](../../.github/workflows/ci.yml) for the tested versions.

1. For API development, use Python 3.12 and uv. Follow [backend setup](../../backend/README.md) to create `backend/.venv`.
2. For the website, use Node 22 and pnpm. Follow [web setup](../../web/README.md).
3. For the learner app, install Flutter, run `(cd mobile && flutter pub get)` and check `flutter devices`. See [mobile configuration](../../mobile/README.md) for release links and recovery email setup.
4. For optional code review tools, run `uv --directory tools/mcp-code-review sync --python 3.12 --frozen`. Recreate the environment after relocating a checkout because executable paths can be absolute.

Use the environment examples at the root and inside each app. Preserve existing local files. Supply development credentials only. The [launcher](../../run) reads selected variables from root `.env.local` and respects existing shell values. Keep service credentials out of web client and Flutter configuration.

Start a component with the [command guide](COMMANDS.md). Private GED inputs are only needed for source-dependent work. See [data pipeline](DATA_PIPELINE.md).
