"""Reconcile the two blind packets with the frozen submissions and count masked outcomes."""
import csv
import json
from collections import Counter
from pathlib import Path

root = Path(__file__).resolve().parents[1]
review = root / 'review'


def read(path):
    return json.loads(path.read_text())


banks = [read(folder / 'bank/batches/submission.json')
         for folder in (root.parent / '20261211t083646z-reading-evidence',)]
banks.append(read(review / 'first-snapshot.json'))
full = read(review / 'learner/pairs.json')
mapping = read(review / 'mapping.json')
masked = read(review / 'masked.json')
labels = read(review / 'masked-map.json')
with (review / 'masked.csv').open() as stream:
    answers = list(csv.DictReader(stream))
assert len(full) == len(labels) == len(answers) == 12
assert {a['label'] for a in answers} == set(labels) == set(masked)
assert set(labels.values()) == set(full) == set(mapping)
totals = {1: Counter(), 2: Counter()}
print('Version | Slot | Pair | Masked ID | Choice | Key | Cue | Passage words')
for row in sorted(answers, key=lambda x: labels[x['label']]):
    key = row['label']
    pair = labels[key]
    meta = mapping[pair]
    version = meta['version']
    item = banks[version - 1][int(meta['slot'][2:]) - 1]
    assert item['id'] == meta['id'] and item['solution'] == meta['solution']
    assert full[pair] == {f: item[f] for f in ('prompt', 'passage', 'format', 'choices')}
    assert masked[key] == {f: item[f] for f in ('prompt', 'choices')}
    answer = 'ABCD'[item['choices'].index(item['solution']['answer'])]
    assert row['choice'] in list('ABCD') and row['cue'] in ('decisive', 'lean', 'guess')
    if row['choice'] == answer:
        totals[version][row['cue']] += 1
    print(version, meta['slot'], pair, key, row['choice'], answer, row['cue'],
          len(item['passage'].split()), sep=' | ')
for version, counts in totals.items():
    print('V', version, ' matches: ', sum(counts.values()), '/6 ', dict(counts), sep='')

# The control review uses completed submissions with shuffled choices.
from collections import defaultdict
control = read(review / 'control.json')
control_map = read(review / 'control-map.json')
banks[1] = read(root / 'bank/batches/submission.json')
with (review / 'control.csv').open() as stream:
    checks = list(csv.DictReader(stream))
assert len(checks) == 12 and {q['label'] for q in checks} == set(control_map)
found = defaultdict(Counter)
print('Version | Slot | Control ID | Choice | Key | Cue')
for row in checks:
    label = row['label']
    v, slot, correct = control_map[label]
    question = banks[v-1][slot-1]
    prompt = control[label]
    assert set(prompt) == {'prompt', 'choices'}
    assert prompt['prompt'] == question['prompt']
    assert sorted(prompt['choices']) == sorted(question['choices'])
    assert prompt['choices']['ABCD'.index(correct)] == question['solution']['answer']
    if row['choice'] == correct:
        found[v][row['cue']] += 1
    print(v, 'RE'+str(slot), label, row['choice'], correct, row['cue'], sep=' | ')
for v in [1,2]:
    print('Control V', v, ' matches: ', sum(found[v].values()), '/6 ', dict(found[v]), sep='')

final = {q['id']:q for q in read(root / 'final/batches/practice.json')}
directory = root / 'final-review'
keys = read(directory / 'private-map.json')
packet = {q['label']:q for q in read(directory / 'masked.json')}
with (directory / 'masked.csv').open() as stream:
    final_answers = list(csv.DictReader(stream))
assert len(final_answers) == len(final) == 6 and {row['label'] for row in final_answers} == set(keys)
print('Final | Label | Slot | Choice | Key | Cue')
for row in final_answers:
    name = row['label']
    q = final[keys[name]]
    assert packet[name] == dict(label=name, prompt=q['prompt'], choices=q['choices'])
    answer = 'ABCD'[q['choices'].index(q['solution']['answer'])]
    print('Final',name, 'RE'+str(list(final).index(q['id'])+1),row['choice'],answer,row['cue'],sep=' | ')
