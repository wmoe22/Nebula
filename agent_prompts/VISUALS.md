# GED visual references and author handoff

## How the author checks the reference

After building the classified and reassessed collections, run `python3 scripts/authoring/ged_visual_index.py`. Read `work/ged-coverage/visual-index/NN.json` for the assigned two-digit task. Match each record by file, line and part. The index includes shared group locations, picture OCR markers, table markup, references to graphics, nearby hints and local page scans.

- **inspect** means the question or shared material has a possible visual cue.
- **nearby** means only surrounding text has a cue. The figure might belong to a different exercise.
- **unknown** means no cue was detected. OCR can drop an entire diagram without leaving a marker.

Check the original image for each example used to establish visual design. Use the question number and wording to verify the estimated page and inspect adjacent pages, including any page before a shared set. Include answer choices containing figures. Read the underlying PDF when a scan is unclear. Log the book, confirmed page and question, visual type, labels, quantity of information, which items use it, and what becomes impossible if it is covered. Record when the checked example is text-only or remains unresolved. Estimate frequency only from inspected examples and describe sampling limits. Never count keyword hits as verified images.

## Who does what

1. The author decides whether a visual is needed. Use standard accessible tables for tabular data when the representation fits. Specify diagrams or graphs when the representation matters to the task. Keep information in the intended place so the stem or a sibling cannot supply the answer independently.
2. For every group, record the item IDs, visual requirement, type, method, purpose, title, data or geometry, units, scale, intervals, labels, legend, omitted text, constraints and per-item dependencies. Use original data and layout. Include a non-leading accessible description. Mark the handoff pending until rendered.
3. A dedicated visual creator runs only when artwork is requested. Use the author's specifications to decide layout, line weights, font size and spacing. Escalate conflicting data. Do not invent missing information or trace a reference.
4. The supervisor compares the rendered group with the reference pattern and checks originality. The style editor checks label readability and wording. A quality reviewer solves from the final display without seeing the key, verifies the data and scales against the specification and checks every linked answer. Inspect the smallest supported screen. Keep the visual version on hold until this is complete.

A written specification does not establish that a finished graph is accurate or accessible. Keep any reviewed text or table version separate from the planned illustrated version.
