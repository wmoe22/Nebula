from collections import defaultdict

from app.schemas import SkillReadiness, SkillType

SKILLS: tuple[SkillType, ...] = ("vocab", "grammar", "reading", "listening")
RECENT_WINDOW = 30


def compute_readiness(attempts: list[dict]) -> tuple[int, list[SkillReadiness]]:
    by_skill: dict[str, list[bool]] = defaultdict(list)
    for row in attempts:
        skill = str(row.get("skill") or "")
        if skill not in SKILLS:
            continue
        if len(by_skill[skill]) < RECENT_WINDOW:
            by_skill[skill].append(bool(row.get("correct")))

    breakdown: list[SkillReadiness] = []
    non_empty_scores: list[int] = []
    for skill in SKILLS:
        window = by_skill[skill]
        if not window:
            breakdown.append(SkillReadiness(skill=skill, accuracy=0, attempts=0))
            continue
        pct = round((sum(1 for ok in window if ok) / len(window)) * 100)
        non_empty_scores.append(pct)
        breakdown.append(
            SkillReadiness(skill=skill, accuracy=pct, attempts=len(window))
        )

    overall = (
        round(sum(non_empty_scores) / len(non_empty_scores))
        if non_empty_scores
        else 0
    )
    return overall, breakdown
