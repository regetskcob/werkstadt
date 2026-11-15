# Werkstadt

Live view of my projects as a full-screen top-down toy-brick town: each repo is a town, Claude sessions walk around, commits into open-source cores show up as traffic, the latest releases orbit as satellites, and red CI brings a storm over just that town.

## Run

```sh
python3 collector.py          # http://localhost:7777, TV mode: /?tv
```

`collector.py` uses only the Python standard library. It scans `~/dev` (depth 2) every 60 s with `git`, and polls the latest GitHub Actions run per active repo with `gh` every 3 min (read-only, triggers nothing). Settings: `werkstadt.json` (aliases, OSS cores, traffic links, intervals).

## Docker harbour

Images as ships, containers on the quay. Images come from the repos: every `ghcr.io/<owner>/<name>` reference in tracked files (HA app templates with `{arch}` are expanded to amd64/aarch64) is looked up anonymously in the GitHub registry for its newest version and size, every 15 min. Repos with a Dockerfile but no published image show up as "nur Dockerfile". Containers need a Docker host: the collector runs `docker ps -a` and `docker images` every 60 s; set `"docker_hosts": ["ssh://user@nas"]` in `werkstadt.local.json` for remote hosts. Without Docker the harbour stays empty.

## Claude sessions

Merge `tool/hooks.json` into `~/.claude/settings.json`. Each hook pipes the event JSON to `tool/hook.sh`, which posts it to `localhost:7777/event` with a 1 s timeout and never blocks. Only session id, repo, event and tool name are kept, never prompts or file contents.

## Autostart (macOS)

```sh
cp tool/de.kalkar.werkstadt.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/de.kalkar.werkstadt.plist
```

## Home Assistant

- Dashboard `werk-stadt` (sidebar "Werkstadt", admins only): one panel view with an iframe on `http://BoWa-MacBook.local:7777/?tv`. Works when HA is opened over plain http in the home network; over https (remote access) browsers block the http iframe.
- `input_number.werkstadt_wartende_sitzungen`: number of sessions waiting for input. The collector posts it to a local-only HA webhook whenever it changes (automation "Werkstadt: wartende Sitzungen übernehmen"). Address and webhook id live in `werkstadt.local.json` (not in git):

```json
{"home_assistant": {"url": "http://<ha-host>:8123", "webhook_id": "<id>"}}
```

The collector calls `curl` for this because macOS blocks Python under launchd from the local network.

## Mapping

| Thing | Shown as |
|---|---|
| Repo, by files and commits (30 d) | metropolis / town inside the rail ring, villages and OSS cores outside, linked by branch line and country road |
| Open-source core (`oss`) | harbour village with lighthouse |
| Shared standard (`werk`) | factory |
| Each new commit (last 30 min on load, then live) | one car trip: feeder → core, otherwise one lap around its own town; ticker bottom right |
| Session working / waiting / idle | blue figure / orange "!" / grey "z" |
| Subagents | small figures |
| Releases ≤ 14 days | satellites |
| Latest CI run failed | storm over that town |
| Activity: session working or commit < 30 min (hot), uncommitted changes or commit < 3 h (warm) | crane turning fast + beacon, most lights at night; crane slow, some lights; otherwise dark |

`web/region-iso.html` is the earlier isometric version, `web/stadt-stilprobe.html` the style draft for a per-town detail view (not wired to data yet).
