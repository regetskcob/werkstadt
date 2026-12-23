# Werkstadt

Public live map of projects as a toy-brick town. Overview, setup and data sources in `README.md`.

- `collector.py` gathers the data, `web/index.html` draws it, `mcp_server.py` serves it to Claude, `setup.py` installs, `tool/hook.sh` is the Claude Code hook.
- Python standard library only, no build step, no account.
- Settings are in `werkstadt.local.json` and stay out of Git.
- Public repository: no private project names, addresses or webhook ids; pictures in `docs/images/` come from demo mode.
- Code, docs and issues in English, commits in German.
