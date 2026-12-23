"""Post hoc option diagnostics. Never change the locked editorial decision."""

import check as c
from review import indexed, lock


def bounds(inputs, options):
    f, t, g, u = map(c.number, inputs)
    values = list(map(c.number, options))
    # A nontrivial conditional probability makes the joint event strictly
    # smaller than the first event. The second marginal needs separate evidence.
    return dict(
        below_first=sum(v < f / t for v in values) if 0 < g < u else None,
        displayed_denominators=len({s.split("/")[-1] for s in options if "/" in s}),
        reduced_denominators=len({v.denominator for v in values}),
    )


def main():
    learner, mapping = c.blind()
    solves = indexed("blind.json", mapping)
    lock(
        "blind-lock.json", ["freeze.json", "learner.json", "mapping.json", "blind.json"]
    )
    output = {}
    for q in learner:
        label = q["label"]
        if mapping[label]["id"].startswith("P"):
            output[label] = bounds(solves[label]["inputs"], q["choices"])
    c.save("option-diagnostics.json", output)
    # Independently read the second marginal from the six frozen scenarios.
    # R02 draws without replacement, so its second marginal differs from the
    # conditional probability that the solver used for the product.
    second = dict(R02="4/13", R03="7/10", R05="1/7", R08="8/18", R14="5/12", R15="3/10")
    if set(output) != set(second):
        raise ValueError("Different probability packet")
    details = {
        q["label"]: dict(
            **output[q["label"]],
            second_marginal=second[q["label"]],
            below_second=sum(
                c.number(x) < c.number(second[q["label"]]) for x in q["choices"]
            ),
        )
        for q in learner
        if q["label"] in second
    }
    c.save("both-marginals.json", details)
    print(details)


if __name__ == "__main__":
    main()
