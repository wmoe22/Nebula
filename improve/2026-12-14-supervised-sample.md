# Twelve questions for owner review

Open `work/ged-editorial-02/index.html` locally. The page contains three questions per subject with hidden answers and explanations. The numbered questions map to project task IDs in the task list. The intended level is lower-medium. Learners have not tested the difficulty.

The GPT-6.2 Sol author at medium effort read the 93 clear matches for the 12 selected tasks from the 2,018 classified examples. Math contributed 19, Language Arts 26, Science 23 and Social Studies 25. The author checked the closest groups against the preparation book PDFs and recorded gaps in the private subject notes. The classification count is broader than the PDF-verified evidence.

The [author](../agent_prompts/AUTHOR.md) and [supervisor](../agent_prompts/SUPERVISOR.md) now check whether the intended reasoning survives when choices are read alone or beside related questions. The independent GPT-6.2 Sol supervisor at high effort locked 12 answers before checking the keys. All matched. The author revised tasks 28–30, 47, 52 and 53 to remove clues and strengthen competing choices. The supervisor then cleared all 12 for owner review.

The [originality screen](../agent_prompts/ORIGINALITY.md) covered 37 reference files and the submission itself. No approved bank items were available. The supervisor cleared two numeric formatting matches and two echoes within the questions and explanations. The private run keeps the initial drafts in `v0/`, decisions in `SUPERVISION.md` and checks in `check.py`. Rebuild with `python3 work/ged-editorial-02/preview.py`. No publication, bank admission or owner acceptance.
