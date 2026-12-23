# GED scripts

Run commands from the repository root. The original top-level script names are relative symlinks. Edit the implementation in its folder. Git checkouts need symlink support for the old commands. Python modules also run directly, for example `python3 -m scripts.bank.ged_bank`.

| Folder | Implementations |
| --- | --- |
| [bank](bank/) | Validate or stage banks, plan forms and export admin metadata |
| [authoring](authoring/) | Prepare blind packets and independent review material |
| [benchmarking](benchmarking/) | Score historical items, compare versions and verify trials |
| [extraction](extraction/) | Extract references, import previews and index visuals |
| [cleaning](cleaning/) | Bash launchers for repairs and PDF follow-up |
| [validation](validation/) | Check layout and brand rules |
| [tests](tests/) | Unit tests for scripts and pipeline packages |

Run `python3 -m scripts.bank.ged_intake` for the [private December draft replay](../improve/2026-12-15-private-intake.md). Add `--worklist` to inspect holds by passage.

## Local checks

For private editorial calibration, use [the owner feedback procedure](../agent_prompts/OWNER_FEEDBACK.md) with `scripts/authoring/ged_owner_feedback.py`.

```bash
make check
python3 scripts/ged_bank.py
python3 scripts/export_ged_admin_metadata.py --check
python3 scripts/ged_quality.py
python3 scripts/ged_benchmark.py
python3 scripts/ged_reference_trial.py verify
python3 scripts/index_ged_reference_visuals.py --check
```

The last checks depend on historical evidence and local references. See [data setup](../docs/development/DATA_PIPELINE.md). Use `--check` when inspecting generated metadata. Omitting it can rewrite files.

## Supervised GED authoring

The [private Qwen pilot](../improve/2026-12-18-ged-qwen-loop.md) documents the bounded [Modal runner](authoring/ged_qwen_loop.py), its input and the independent checks.

See [reference guide commands](../agent_prompts/REFERENCE_GUIDES.md) for local task lookup, rotating discovery, group inspection and usage records.

Use [the author guide](../agent_prompts/AUTHOR.md) to maintain private task classifications and [the originality policy](../agent_prompts/ORIGINALITY.md) to inspect similarities. Both commands print private output. Supply an actual submission directory in place of NEW-RUN.

```bash
python3 scripts/authoring/ged_examples.py 01
python3 scripts/authoring/ged_originality.py work/NEW-RUN
```

## Pipeline status and costs

```bash
./scripts/clean_ged.sh status
./scripts/improve_ged.sh status
```

Use explicit `status` for inspection. The cleaner defaults to `run`. Both launchers support `start` and `run`, which can submit paid Modal work. Check the input manifest, completed checkpoints and budget before starting either.

Keep these package paths stable for workers and historical runs.

- [ged_data_cleaner](ged_data_cleaner/) handles section repair and editions.
- [ged_pdf_trial](ged_pdf_trial/) handles page sampling and crop reviews.
- [ged_md_cleanup](ged_md_cleanup/) processes OCR and Markdown inputs.
- [ged_chunks](ged_chunks/) builds and verifies chapter exports.

- [GED refinement](../improve/data-refinement/README.md) covers the private local inventory and pilot preparation in [ged_refinement](ged_refinement/).
