# Demo assets

Smoke tests and a metadata layer for this demo, added 2026-11-30. Nothing in this folder is SML: AtScale
ignores it, so it does not change the deployed model.

| Path | What it is |
|---|---|
| `nlq_smoke_tests.sql` | One query per demo question (NLQ), plus checks, written against the raw Databricks tables. Each has an `Expect:` line with the answer the demo should give. |
| `metadata/catalog.yaml` | Agent-readable description of the data: tables, columns, allowed values, joins, metric formulas, glossary, NLQ-to-field mapping. The source of truth for everything else in `metadata/` and `databricks/`. |
| `metadata/catalog.json`, `dbt/`, `osi/`, `atlan/` | The same catalog rendered for other tools; see `metadata/README.md`. |
| `databricks/05_metadata.sql` | Table and column COMMENTs for the existing Databricks tables. Changes no data. |
| `databricks/06_tags.sql` | Optional tags. |

## Smoke tests

Run from this folder: paste into a Databricks SQL editor (or notebook) attached to the demo's SQL warehouse.
Compare each result with its `Expect:` line; a difference is either a data change or a model bug.

**Last run:** EXECUTED 2026-11-28 against Databricks (read-only, one statement at a time): all 9 statements returned rows and every result matches its Expect: line. Every Expect: line comes from the deployed AtScale model on demo2 (catalog claims_cost_trend_catalog_main, model claims_cost_trend) via the AtScale MCP on 2026-11-26. Compare each result with its Expect: line and report any difference.

## Metadata

Applies comments only; it changes no data:

```bash
# run in a Databricks SQL editor attached to the demo warehouse:
#   databricks/05_metadata.sql
#   databricks/06_tags.sql   (optional, needs APPLY TAG)
```

`catalog.yaml` describes the model as deployed on demo2 on 2026-11-26. If this PR also changes model
metrics, the catalog notes about those issues describe the old behavior until the catalog is re-rendered
after redeploying. To change it, edit `catalog.yaml` and re-render with the `use-case-bundle-generator`
skill (`scripts/emit_metadata.py`); never edit the rendered files by hand.
