import argparse
import json
import pickle
from collections import Counter
from pathlib import Path


def load(path):
    with open(path, 'rb') as f:
        return pickle.load(f)


def save(path, data):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as f:
        pickle.dump(data, f)


def rows(data):
    data = list(data)
    if not data or any(not isinstance(s, str) or y not in (0, 1, 2) for s, y in data):
        raise ValueError('Expected non-empty (text, label 0/1/2) pairs')
    return data


def main():
    p = argparse.ArgumentParser()
    p.add_argument('mode', choices=['audit', 'counts', 'lowercase', 'ood', 'rephrased'])
    p.add_argument('--cv', required=True)
    p.add_argument('--source')
    p.add_argument('--output')
    args = p.parse_args()
    cv = load(args.cv)[0]
    if set(cv) != set(range(5)):
        raise ValueError('Expected integer folds 0–4')
    for k in cv:
        rows(cv[k]['training']); rows(cv[k]['validation'])
    tr = cv[0]['training']
    val = rows(cv[0]['validation'])
    if args.mode == 'counts':
        c = Counter(y for _, y in val)
        n = min(50, *(c[y] for y in range(3)))
        if n == 0:
            raise ValueError('A class is missing')
        print(n)
        return
    if args.mode == 'audit':
        failed = False
        if list(cv) != sorted(cv):
            print("WARNING: legacy few-shot fold iteration order differs; rerun P2 for matching demonstrations")
            failed = True
        for k, fold in cv.items():
            v = rows(fold['validation'])
            print('Fold', k, 'training', Counter(y for _, y in fold['training']), 'validation', Counter(y for _, y in v))
            for kind in ('0-shot', 'few-shot'):
                path = Path(args.source) / f'qwen-0.5b-instruct_{kind}_{k}.json'
                try:
                    d = json.loads(path.read_text())
                    if set(d) != {str(i) for i in range(len(v))}:
                        raise ValueError('Wrong prediction indices')
                    for i, (s, y) in enumerate(v):
                        if (d[str(i)]['sentence'], d[str(i)]['label']) != (s, y):
                            raise ValueError(f'Text or label mismatch at {i}')
                    dist = Counter(x['predicted_label'] for x in d.values())
                    mismatch = sum(x['predicted_label'] != {'A': 2, 'B': 1, 'C': 0}.get(x['generated_string'].strip(), -1) for x in d.values())
                    print(path.name, 'n=', len(d), 'predictions=', dict(dist), 'strict parser differences=', mismatch)
                    failed |= bool(mismatch or any(y not in (0,1,2,-1) for y in dist))
                except (OSError, ValueError, KeyError, TypeError) as e:
                    failed = True
                    print('FAIL', path, e)
        if failed:
            raise SystemExit(1)
        return
    if args.mode == 'lowercase':
        new = [(s.lower(), y) for s, y in val]
    elif args.mode == 'ood':
        obj = load(args.source)
        if isinstance(obj, list) and obj and isinstance(obj[0], dict):
            obj = obj[0][0]['validation']
        elif isinstance(obj, dict):
            obj = obj[0]['validation']
        new = rows(obj)
    else:
        records = json.loads(Path(args.source).read_text())
        seen = set()
        new = []
        for r in records:
            i = r['original_order_idx']
            if i in seen or not 0 <= i < len(val) or tuple(val[i]) != (r['sentence'], r['label']):
                raise ValueError(f'Invalid paraphrase index or label: {i}')
            if not r['paraphrased_sentence'].strip():
                raise ValueError(f'Empty paraphrase at {i}')
            seen.add(i)
            new.append((r['paraphrased_sentence'], r['label']))
        n = min(50, *(Counter(y for _, y in val)[y] for y in range(3)))
        if n < 1 or Counter(y for _, y in new) != Counter({y: n for y in range(3)}):
            raise ValueError('Paraphrase dataset incomplete or unbalanced')
    print(args.mode, len(new), Counter(y for _, y in new))
    save(args.output, [{0: {'training': tr, 'validation': new}}])


if __name__ == '__main__':
    main()
