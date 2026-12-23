"use strict";
const $ = (id) => document.getElementById(id),
  txt = (id, s) => ($(id).textContent = s);
const storageKey = "nebula.ged.test-review.230.v1";
const ids = new Map(cards.map((c) => [c.id, c]));
const subjects = [...new Set(cards.map((c) => c.subject))];
const filters = ["subject", "source", "filter"];
const verdicts = {
  accepted: "Yes",
  wrong: "No",
  unsure: "Unsure",
  corrected: "Corrected",
};
const label = (s) => (s === "Language" ? "Language Arts" : s);
const name = (t) => t + " · " + tasks[t].name;
const isTask = (t) => typeof t === "string" && Object.hasOwn(tasks, t);
let reviews = {},
  events = [],
  trail = [],
  current,
  queue = [],
  page = 1,
  blocked = false;
const review = (c) =>
  reviews[c.id] || { done: false, choice: "", notes: "", issue: false };
const verdict = (c, choice) =>
  choice === c.task ? "accepted" : isTask(choice) ? "corrected" : choice;
function verify(v) {
  const c = ids.get(v.id);
  return (
    c &&
    v.suggested === c.task &&
    typeof v.notes === "string" &&
    typeof v.done === "boolean" &&
    (v.choice === "wrong" ||
      v.choice === "unsure" ||
      (isTask(v.choice) && tasks[v.choice].subject === c.subject) ||
      (!v.done && !v.choice))
  );
}
function save() {
  try {
    if (blocked) throw Error();
    localStorage.setItem(
      storageKey,
      JSON.stringify({
        revision,
        reviews,
        events,
        trail,
        current: current?.id,
        finished: current === null,
        filters: filters.map((k) => $(k).value),
      }),
    );
    txt("saved", "Saved in this browser");
  } catch {
    $("saved").className = "error";
    txt("saved", "Storage unavailable. Export JSON before closing.");
  }
}
function updateProgress() {
  const n = cards.filter((c) => review(c).done).length;
  txt("progress", n + " / 230 reviewed");
  $("bar").value = n;
  $("back").disabled = !trail.some((id) => id !== current?.id);
}
function match(c) {
  if ($("subject").value && $("subject").value !== c.subject) return false;
  if ($("source").value && $("source").value !== c.source) return false;
  const v = review(c);
  switch ($("filter").value) {
    case "":
      return true;
    case "pending":
      return !v.done;
    case "issue":
      return v.issue;
    default:
      return v.done && v.verdict === $("filter").value;
  }
}
function render(preferred = current, finished = false) {
  queue = cards.filter(match);
  current = finished ? null : queue.includes(preferred) ? preferred : queue[0];
  $("jump").replaceChildren(
    ...queue.map((c, i) => new Option(i + 1 + " / " + queue.length, c.id)),
  );
  $("jump").disabled = !queue.length;
  $("skip").disabled = !current || queue.length < 2;
  $("empty").hidden = !!current;
  document.querySelector("main").hidden = !current;
  updateProgress();
  if (!current) {
    txt(
      "finish",
      queue.length
        ? "All cards in this view have been reviewed."
        : "No cards match these filters.",
    );
    if (queue.length) $("jump").selectedIndex = -1;
    save();
    return;
  }
  const c = current,
    v = review(c);
  $("jump").value = c.id;
  txt("badge", label(c.subject));
  txt("origin", c.source);
  txt("number", "Card " + (cards.indexOf(c) + 1));
  txt("location", c.section + " · Line " + c.line);
  $("stem").innerHTML = c.question;
  $("shared").hidden = !c.passage;
  if ($("passage").innerHTML !== c.passage) {
    $("passage").innerHTML = c.passage;
    $("shared").open = false;
    $("passage").scrollTop = 0;
  }
  $("more").open = false;
  $("context").innerHTML =
    c.before + "<hr><b>Current question</b>" + c.question + "<hr>" + c.after;
  txt("label", name(c.task));
  txt("guide", tasks[c.task].guide);
  txt("state", v.done ? verdicts[v.verdict] : "");
  for (const id of ["accepted", "wrong", "unsure"])
    $(id).setAttribute("aria-pressed", String(v.verdict === id));
  $("type").replaceChildren(
    new Option("Select a different type…", ""),
    ...Object.keys(tasks)
      .sort()
      .filter((t) => tasks[t].subject === c.subject && t !== c.task)
      .map((t) => new Option(name(t), t)),
  );
  $("type").value = v.correction || (v.verdict === "corrected" ? v.choice : "");
  $("feedback").value = v.notes;
  $("issue").checked = v.issue;
  $("edits").open = !!(v.notes || v.issue || $("type").value);
  definition();
  save();
  window.scrollTo(0, 0);
}
function definition() {
  const t = $("type").value;
  txt("definition", t ? tasks[t].guide : "");
  $("correct").disabled = !t;
}
function entry(c, choice, done) {
  return {
    id: c.id,
    suggested: c.task,
    assessed: c.task,
    choice,
    verdict: verdict(c, choice),
    notes: $("feedback").value,
    issue: $("issue").checked,
    done,
    updated: new Date().toISOString(),
  };
}
function draft() {
  const v = review(current);
  reviews[current.id] = {
    ...entry(current, v.choice, v.done),
    correction: $("type").value,
  };
  definition();
  save();
}
function decide(choice) {
  if (!current || !choice) return;
  const c = current,
    i = queue.indexOf(c),
    v = entry(c, choice, true);
  reviews[c.id] = v;
  events.push(v);
  trail.push(c.id);
  const other = [...queue.slice(i + 1), ...queue.slice(0, i)].filter(match);
  const next =
    other.find((r) => !review(r).done) || queue.slice(i + 1).find(match);
  render(next, !next);
}
function back() {
  while (trail.length) {
    const c = ids.get(trail.pop());
    if (!c || c === current) continue;
    if (!match(c)) filters.forEach((id) => ($(id).value = ""));
    render(c);
    return;
  }
}
function pageView(n) {
  const list = scans[current.book];
  page = n;
  txt(
    "page",
    n + " / " + list.length + (n === current.page ? " · estimate" : ""),
  );
  $("image").src = list[n - 1];
  $("image").className = "";
  $("earlier").disabled = n === 1;
  $("later").disabled = n === list.length;
  $("reader").scrollTo(0, 0);
}
$("scan").onclick = () => {
  pageView(current.page);
  $("reader").showModal();
};
$("image").onclick = () => $("image").classList.toggle("zoom");
$("close").onclick = () => $("reader").close();
$("earlier").onclick = () => pageView(page - 1);
$("later").onclick = () => pageView(page + 1);
$("wrong").onclick = () => decide("wrong");
$("unsure").onclick = () => decide("unsure");
$("accepted").onclick = () => decide(current.task);
$("correct").onclick = () => decide($("type").value);
$("feedback").oninput = $("issue").onchange = $("type").onchange = draft;
$("jump").onchange = () => render(ids.get($("jump").value));
$("skip").onclick = () =>
  render(queue[(queue.indexOf(current) + 1) % queue.length]);
$("back").onclick = back;
$("reset").onclick = () => {
  filters.forEach((id) => ($(id).value = ""));
  render(cards.find((c) => !review(c).done) || cards[0]);
};
for (const s of subjects) $("subject").add(new Option(label(s), s));
filters.forEach((k) => ($(k).onchange = () => render()));
document.addEventListener("keydown", (e) => {
  if (
    !current ||
    e.repeat ||
    e.ctrlKey ||
    e.metaKey ||
    e.altKey ||
    $("reader").open ||
    e.target.closest("input,textarea,select,summary")
  )
    return;
  const k = {
    ArrowRight: "accepted",
    ArrowLeft: "wrong",
    ArrowDown: "unsure",
    Backspace: "back",
  }[e.key];
  if (k) {
    e.preventDefault();
    $(k).click();
  }
});
let start = null;
const article = document.querySelector("article");
function drag(e) {
  if (!start || start.pointer !== e.pointerId) return null;
  const x = e.clientX - start.x,
    y = e.clientY - start.y;
  const key =
    Math.abs(x) > 76 && Math.abs(x) > Math.abs(y) * 1.4
      ? x > 0
        ? "accepted"
        : "wrong"
      : y > 82 && y > Math.abs(x) * 1.4
        ? "unsure"
        : null;
  $("hint").hidden = !key;
  txt("hint", verdicts[key] || "");
  return key;
}
article.onpointerdown = (e) => {
  if (!e.isPrimary || e.button !== 0 || e.target.closest("button,details,a"))
    return;
  start = { pointer: e.pointerId, x: e.clientX, y: e.clientY };
  article.setPointerCapture(e.pointerId);
};
article.onpointermove = drag;
article.onpointercancel = () => {
  start = null;
  $("hint").hidden = true;
};
article.onpointerup = (e) => {
  const key = drag(e);
  start = null;
  $("hint").hidden = true;
  if (key) $(key).click();
};
$("export").onclick = () => {
  const entries = cards
    .filter((c) => reviews[c.id])
    .map((c) => {
      const v = review(c),
        { file, line, part, subject, source, book, page } = c;
      return {
        ...v,
        file,
        line,
        part,
        subject,
        source,
        book,
        page,
        originalStatus: "match",
        classification: isTask(v.choice) ? tasks[v.choice].name : v.choice,
        confirmedTask: v.done && !v.issue && isTask(v.choice) ? v.choice : null,
      };
    });
  const out = {
    version: 1,
    revision,
    collection: "ged-tests-230",
    entries,
    history: events,
  };
  const link = document.createElement("a");
  link.href = URL.createObjectURL(
    new Blob([JSON.stringify(out, null, 2)], { type: "application/json" }),
  );
  link.download = "ged-230-" + Date.now() + ".json";
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 2000);
};
$("load").onclick = () => $("file").click();
$("file").onchange = async () => {
  const file = $("file").files[0];
  if (!file) return;
  try {
    const d = JSON.parse(await file.text());
    if (d.version !== 1 || d.revision !== revision || !Array.isArray(d.entries))
      throw Error();
    const rows = d.entries.filter((v) => ids.has(v.id));
    if (
      !rows.length ||
      !rows.every(verify) ||
      new Set(rows.map((v) => v.id)).size !== rows.length
    )
      throw Error();
    const incoming = rows.map((v) => ({
      ...v,
      verdict: verdict(ids.get(v.id), v.choice),
    }));
    const overlap = rows.filter((v) => reviews[v.id]).length;
    if (
      !confirm(
        "Import " +
          rows.length +
          " matching test reviews? This replaces " +
          overlap +
          " existing entries.",
      )
    )
      return;
    for (const v of incoming) reviews[v.id] = v;
    const past = Array.isArray(d.history) ? d.history.filter(verify) : [];
    events.push(...(past.length ? past : incoming.filter((v) => v.done)));
    trail = events.map((v) => v.id);
    $("reset").click();
  } catch {
    alert(
      "No matching reviews found or incompatible backup. Use a JSON export from this deck.",
    );
  } finally {
    $("file").value = "";
  }
};
let finished = false;
try {
  const raw = localStorage.getItem(storageKey);
  if (raw) {
    const d = JSON.parse(raw);
    if (d.revision !== revision || !Object.values(d.reviews).every(verify))
      throw Error();
    reviews = d.reviews;
    events = d.events;
    trail = d.trail;
    current = ids.get(d.current);
    finished = d.finished === true;
    filters.forEach((k, i) => ($(k).value = d.filters[i]));
  }
} catch {
  blocked = true;
}
render(current || cards.find((c) => !review(c).done), finished);
