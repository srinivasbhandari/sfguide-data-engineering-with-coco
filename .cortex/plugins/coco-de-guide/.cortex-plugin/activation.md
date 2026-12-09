# coco-de-guide

Project-scoped CoCo plugin for the TPCH data engineering dbt project (`DEMO_DB.TPCH_TRANSFORMED`).

## Includes

- **Skills** (`./skills`) — workflow skills such as `new-dbt-model`, invoked via `/coco-de-guide:<skill-name>`.
- **Agents** (`./agents`) — specialized subagents for delegated data engineering tasks.
- **Hooks** (`./hooks/hooks.json`) — shell commands that run automatically on agent events (e.g., after file edits).

Enable it from **Agent Settings > Plugins** (project plugins require workspace trust).
