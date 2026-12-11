# Planned Heating

Planned Heating writes tado° heating schedules from fixed weekly schedules, iCal files or URLs, and ad-hoc bookings.

The Home Assistant add-on is a separate package. It installs a tagged release of this application. This repository is the application.

Local setup needs **Python 3.11–3.15**.

```powershell
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
```

Imports are top-level (`services`, `adapter`, `models`), so `src` has to be on `PYTHONPATH`.

```powershell
New-Item -ItemType Directory -Force .cache | Out-Null
$env:PYTHONPATH = "src"
python src/main.py -c config/sample.yaml -d .cache --log-level INFO
```

`-d` / `--data-dir` must already exist. It holds `tado_refresh_token.json`, `tado_schedules.json`, `ical_calendar_events.json`, `ad_hoc_bookings.json`, and `ui_status.json`.

- `-c` / `--config-file`: YAML (`.yaml`, `.yml`) or JSON settings.
- `--log-level`: `DEBUG`, `INFO`, `WARNING`, `ERROR`, or `CRITICAL`. Default is `INFO`.
- `-l` / `--log-file`: optional daily log, seven backups. The parent directory must already exist.
- `--web-port`: port of the German web UI. Default is `8000`.

`config/sample.yaml` is the runtime example. Copy it to `config/home.yaml` for a real home. That file is not in git. `.vscode/launch.json` starts `src/main.py` with `config/home.yaml`.

```powershell
python -m unittest discover -s tests -p "test_*.py" -v
```

Current version **0.7.0**, git tag `v0.7.0`. Changelog: [CHANGELOG.md](CHANGELOG.md).

Maintainer: Andreas Krutscher. License: MIT.
