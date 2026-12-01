# Pauhu AI Governance

AI governance method: register, assess, change and monitor AI systems with evidence. Free developer key via GitHub.

This repository is a base pack: the open method in [METHOD.md](METHOD.md), plus everything an AI coding assistant needs to connect to the Pauhu demo backend over MCP. Fork it and build your own expansion pack.

## Quickstart

1. Get a free Pauhu developer key by signing in with GitHub at https://api.pauhu.dev/v1/dev/github/start (terms: https://pauhu.dev/developer-terms/). Free, 90 days, 50 requests a day (reset 00:00 UTC), at most 5 a minute.
2. Set it in your own environment: `export PAUHU_DEV_KEY=...`
3. Run one example: `bash examples/quickstart.sh`, `node examples/quickstart.mjs` or `python3 examples/quickstart.py`. Without a key, each stops and says where to get one.
4. To connect an AI assistant, use `examples/mcp-config.json` or `server.json`. Instructions for agents are in [AGENTS.md](AGENTS.md).

## The Method

[METHOD.md](METHOD.md) is a step-by-step method you can run with your own tools, with checkable acceptance criteria and what each check does and does not prove.

## Utensils

Empty templates and checks for the files the method names. Each check prints PASS, FAIL or SKIP and exits 1 only on FAIL. SKIP means the record has no entries yet, so nothing was verified; on an empty template a PASS means there was no record to fail, not that the work was done. A check proves record format and links, not that the method is complete, and it never runs a test or reads a served copy.

- `register.tsv`: one row per AI system (id, owner, purpose, users, data sources, decision, risk class, version).
- `forbidden-uses.md`: the forbidden uses for each system, with signer and date.
- `data-sources.tsv`: each data source with its permission or open flag, personal data, lawful basis and retention.
- `tests/`: held-out test records per system version (`tests/TEMPLATE.md`).
- `decision-points.md`: each required human step, with role, information shown and the record.
- `incidents/`: one record per incident (`incidents/TEMPLATE.md`).
- `changes.log`: one line per change with approver and test run.
- `checks/check-register.sh`: fails a register row with a blank owner, purpose or risk class.
- `checks/check-forbidden-uses.sh`: fails a system section with no signer, date or forbidden use.
- `checks/check-data-sources.sh`: fails a source with neither a permission nor an open flag.
- `checks/check-tests.sh`: fails a test record with a blank field, a date that is not a real calendar date, or limits dated after the run. No record: SKIP. No test is run.
- `checks/check-decision-points.sh`: fails a decision point with no record.
- `checks/check-incidents.sh`: fails an incident with a blank field, or open with no owner.
- `checks/check-changes-log.sh`: fails a change line with a blank approver or test run.
- `.github/workflows/checks.yml`: runs every script in `checks/` on push.

Section headings in angle brackets (for example `## <system-id>`) are placeholders and are skipped by the checks.

## The Pauhu Menu

This repository is one item on [the Pauhu Menu](https://github.com/pauhu), which lists every Pauhu repository and the developer key terms in one place.

## Build Your Own Expansion Pack

Fork this base pack and add your own tools; see [EXTENDING.md](EXTENDING.md). Keep the LICENSE and NOTICE files.

## Licence

METHOD.md is licensed under CC BY 4.0, with credit to Pauhu Ltd. Every other file in this repository, including code, configuration, README.md, AGENTS.md and llms.txt, is licensed under the Apache License 2.0 ([LICENSE](LICENSE), [NOTICE](NOTICE)).

Copyright © 2026 Pauhu Ltd. Written and maintained by Pauhu Ltd.
