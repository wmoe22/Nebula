# Private GED transcription cleanup

The [cleanup guide](DATA_CLEANING_GUIDE.md) assigns content decisions to the owner. The [runner](../scripts/ged_data_cleaner/runner.py) reads only the four primary subject folders. It never applies a patch, edits a backup, regenerates the visual checklist or admits content into the question bank.

## Start or resume

Run from the repository root. `scripts/clean_ged.sh start` starts the launcher in the background and prints the local log path. Keep the computer awake and online. Run `scripts/clean_ged.sh status` to see saved, pending and rejected sections without making a network request. Use `scripts/clean_ged.sh run` for foreground execution or `scripts/clean_ged.sh local` for a free local report.

Open `work/ged-cleaner/REVIEW.md` after completion. Invalid responses can be retried twice per section. A third failure leaves a manual review entry. Each attempt has its own checkpoint. Once all sections have valid responses or have exhausted retries, it rebuilds the report locally and exits without requesting a GPU.

### What stops a run

- The [source list](../scripts/ged_data_cleaner/sources.json) pins the 38 paths and byte hashes. Additional, missing or changed files block paid uploads. Confirm the source changes yourself before updating that list. Local reports can still run on changed files.
- A local lock prevents concurrent launches in the same checkout. Checkpoints are validated against the input and expected event format. Corrupt checkpoints stop processing. Keep the original record for investigation.
- One invocation gets one A100 with a 25-minute function timeout. The [local allowance](../scripts/ged_data_cleaner/guards.py) permits two paid launches from the time the guard was introduced across pilot and batch modes combined. A launch uses a reservation even if it fails. Previous development runs predate this guard. It cannot enforce a workspace-wide spending cap or coordinate other checkouts. Keep the reservation files in place. The section loop never relaunches a paid invocation on its own.
- The GPU-only estimate at the observed workspace rate of $2.69 per hour is $1.12 per full timeout. Startup, CPU, memory, network and billing adjustments are separate. Verify charges with `uvx --from modal modal billing summary`.

## Private GitHub source

The [private dataset](https://github.com/wmoe22/nebula-ged-references/tree/90940fc14f74844414f86e108eebdcd3ae673b29) holds only 38 original Markdown files and their manifest. The isolated local repository is under `work/ged-private/source/`. Never add its contents or credentials to the app repository. The eight divergent files in the separate copy folders were excluded.

The launcher still reads primary local files for scope checks, queue links, report generation and checkpoint validation. For remote work it sends identifiers, hashes, line ranges and retry counts. The [CPU reader](../scripts/ged_data_cleaner/fetch.py) uses a repository-specific read-only deploy key in Modal Secret `nebula-ged-references-readonly`. The [GitHub loader](../scripts/ged_data_cleaner/github_source.py) verifies the SSH host, pinned commit, tree, file modes, manifest and individual checksums, then reconstructs each numbered excerpt and verifies its prompt hash. The GPU receives excerpts without the key. Remote code uploads are limited to the cleaner modules and manifest.

Use `scripts/clean_ged.sh verify-github` for a CPU-only end-to-end source check. The initial check verified 378 packets. Earlier model scans used the same content from local files. Changing a branch on GitHub alone cannot change what the worker reads. For an intentional update, review the new private commit, refresh both manifests, update the commit pin and recheck coverage and the packet limit. Only the owner should approve dataset changes. To revoke access, remove the Modal deploy key in the private repository settings and delete the named Modal Secret.

## PDF evidence

The local check uses Poppler's `pdftotext` and `pdftoppm` with the cited PDFs in `saved/`. Text matches ignore whitespace and Markdown bold markers. A matching text layer may still omit images or formulas. For example, Math viewer page 177 shows a mixed number where both text versions contain a blank. Check the rendered page before correcting any gap. Unmatched or ambiguous lines need manual review. A citation located by proximity may be for a neighboring item. These checks cannot determine whether a published key is correct.

## Local scan

Run from the repository root with Python 3.12.

```bash
python3 scripts/index_ged_reference_visuals.py --check
python3 -m scripts.ged_data_cleaner.runner
python3 -m unittest scripts.tests.test_ged_data_cleaner
```

Inspect the ignored local directory `work/ged-cleaner/`. Each run rebuilds the reports. Matching checked entries marked `- [x]` carry over. Keep personal notes separately.

| File | Purpose |
| --- | --- |
| `REVIEW.md` | Clickable source locations. Includes short private excerpts. Check AI suggestions separately from local spacing flags. |
| `review.json` | Possible defects with one-based source lines. A gap between words can be deliberate, particularly in Math. |
| `formatting.patch` | Optional whitespace edits generated by local rules. For a nonempty patch, run `git apply --check work/ged-cleaner/formatting.patch` to test applicability without editing sources. |
| `manifest.json` | Original SHA-256 hashes, proposed edit lines and counts of valid, rejected and pending model packets. |
| `visuals.json` | Locations of existing visual markers. A marker can cover several questions. |
| `unconfirmed.json` | Valid AI flags that lack a matching local signal. They stay outside the prioritized queue. |
| `boundaries.json` | Local numbering matches. Some can be explanations or examples. Never use the count as inventory. |
| `sections/` | Atomic checkpoints tied to the input file hash, line range, model revision and exact prompt. |

Local rules preserve fenced text, answer labels, hard breaks and visual placeholders. They check for replacement characters, repeated long question lines and Math spacing gaps. A marker within five lines is a navigation aid, with no guarantee it belongs to the same question.

## Optional paid scan

The following commands use the verified private GitHub snapshot from the authenticated Modal workspace. Use the pilot first. The second command processes outstanding sections. Each invocation requests a single A100 80 GB, with a 1,500-second function timeout and separate startup allowance. These limits apply per invocation. They are not a dollar cap. Check charges between runs. No automatic relaunch occurs.

```bash
uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m scripts.ged_data_cleaner.runner --modal pilot
python3 -m scripts.ged_data_cleaner.pilot
uv run --no-project --python /usr/bin/python3 --with modal==1.7.0 python -m scripts.ged_data_cleaner.runner --modal all
```

The [worker](../scripts/ged_data_cleaner/worker.py) downloads the two checksum-pinned shards of [Unsloth's UD-Q4_K_M conversion](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF) of [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B). It runs a loopback-only llama.cpp server. No PDF, image, answer database or complete repository is provided to the model. The model sees only the instruction and one text packet per request. Weights are downloaded again on a cold start. No persistent Modal volume or web endpoint is created.

Only a line number and a known event type are permitted. A truncated response, duplicate event, blank or out-of-range line, or extra field rejects the entire packet. Rejected packets are logged for review and skipped on resume. Pending packets can resume by rerunning the same command. Keep reports and logs private.

A valid response passed structural checks only. Read the cited lines before drawing conclusions. Long passages may span packets. AI leads require supporting local evidence for priority, such as visibly repeated text or irregular capitalization. No visual recovery, answer validation, difficulty classification or quality scoring takes place.

## What the four-excerpt pilot changed

Qwen returned structured responses on all four pretests. The first attempt hit a 75-second request timeout. A troubleshooting attempt used an incompatible server flag. Removing the flag and allowing 240 seconds for a request worked. The first successful prompt took roughly 93 seconds to process. Subsequent pilot prompts each took about a second or less before generation.

| Pretest | Exact stem lines found by Qwen | Extra Qwen lines | Local matches after adapting rules |
| --- | --- | --- | --- |
| Language | 5/5 | 2 | 5/5 |
| Math | 0/12 | 15 | 12/12 |
| Science | 0/6 | 6 | 6/6 |
| Social Studies | 4/4 | 0 | 4/4 |

The [comparison](../scripts/ged_data_cleaner/pilot.py) counts the actual stem line. Locating a heading can still point to the right item. Since Math and Science often separate headings, citations and stems, the local rules follow the explicit labels. The rules were developed on these four excerpts. Their performance on unseen layouts remains unmeasured.

The full scan uses a separate prompt and separate checkpoints. It asks Qwen only for suspected OCR damage, choice sequence issues, fused lines, missing text and accidental repetition. Neither an empty response nor a flag establishes a question’s quality. Verify each issue manually. The pilot measured locations and provides no accuracy estimate for these five categories.

## December 12 run record

All 378 sections returned structurally valid results after three additional attempts across two rejected sections. The original scan and retries used local inputs. The subsequent CPU-only test fetched the private GitHub snapshot using the deploy key and verified the same 378 packet hashes. No additional GPU scan was needed for the switch.

The owner queue contains 174 Math spacing flags with page previews and four AI flags with local evidence. Some flags share a location. Another 212 model suggestions remain in the unconfirmed file. The formatting patch proposes two trailing blank-line removals. No patch was applied.

The shell launcher reported an error after the final retry results were saved because the script changed during execution. The final launcher passed Bash syntax validation and ran again successfully with zero GPU requests. Avoid editing a live launcher.

## Private repair edition

The follow-up loop completed 378 unique flagged locations in 762 calls. This count happens to equal the number of scan sections. The two stages count different things. Qwen proposed 181 restores, 141 keeps, 55 holds and one reflow. The local evidence checks were stricter. The private edition at `work/ged-cleaner/editions/b3f0d5e2e19c40f6/REVIEW.md` includes 105 printed row images, 12 preserved locations and 261 awaiting review. Two whitespace fixes were included in the copy. Nine files differ from the snapshot. The original Markdown remains unchanged.

The [PDF trial](pdf-first/RESULTS.md) runs separately. The cleaner stays text-only.
