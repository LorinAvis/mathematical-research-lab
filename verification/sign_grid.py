"""Independent checks for the profile proof. Exact column law + phase arithmetic."""
from fractions import Fraction as F
from itertools import combinations, product
from functools import lru_cache
from collections import defaultdict
import json
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
from math import comb

def rounding(x):
    lo = int(x)
    return [(lo, 1 + lo - x), (lo + 1, x - lo)] if lo != x else [(lo, F(1))]

def two_groups(means):
    # Complete four-site groups use the cumulative expected plus counts and independent endpoint roundings.
    assert len(means) in (4, 8)
    probs = [(1 + x) / 2 for x in means]
    paths = [(0, (), F(1))]
    s = F(0)
    for pos in range(0, len(probs), 4):
        p = probs[pos:pos + 4]
        s += sum(p)
        d = [x - sum(p) / 4 for x in p]
        paths2 = []
        w = sum((a * b for r, c, a in paths for z, b in rounding(s) if 1 <= z - r <= 3))
        assert w >= F(1, 2)
        for r, c, a in paths:
            for z, b in rounding(s):
                j = z - r
                for S in combinations(range(4), j):
                    correction = 1 if j in (0, 4) else 1 + 12 * sum((d[i] for i in S)) / (j * (4 - j) * w)
                    assert correction >= 0
                    new = tuple((1 if i in S else -1 for i in range(4)))
                    paths2.append((z, c + new, a * b * correction / comb(4, j)))
        paths = paths2
    assert sum((q for z, c, q in paths)) == 1
    for i, u in enumerate(means):
        assert sum((c[i] * q for z, c, q in paths)) == u
    return paths

@lru_cache(None)
def covariance(means):
    paths = two_groups(means)
    rows = []
    for i in range(len(means)):
        rows.append([sum((q * c[i] * c[j] for z, c, q in paths)) - means[i] * means[j] for j in range(i + 1)])
    for n in range(1, len(means) + 1):
        S = sum((q * (sum(c[:n]) - sum(means[:n])) ** 2 for z, c, q in paths))
        assert S <= 64 and S == sum((2 * sum(row) - row[-1] for row in rows[:n]))
    return rows

def column_test():
    d = 5
    b = []
    for j in range(160):
        # Small rational proxy for the two BV envelopes and d-periodic modulation, not an asymptotic stage.
        carrier = [1, 2, -1, -1, 2][j % d]
        window = 1 if 8 <= j < 72 else (-1) ** j if 96 <= j < 151 else 0
        b.append(F(carrier * window, 64))
    cells = {}
    for left, D in [(0, 10), (80, 20)]:
        for r in range(D):
            col = list(range(left + r, left + 80, D))
            a = covariance(tuple((b[i] for i in col)))
            for i, j in enumerate(col):
                cells[j] = [(j - col[q], v) for q, v in enumerate(a[i])]
    C = defaultdict(F)
    a = defaultdict(F)
    for j, x in enumerate(b):
        for t, v in cells[j]:
            C[t] += v
            if t:
                C[-t] += v
        for s, y in enumerate(reversed(b[:j + 1])):
            a[s] += x * y
            if s:
                a[-s] += x * y
        assert all((t % (2 * d) == 0 and abs(t) <= 28 * d for t in C))
        assert 0 <= sum(C.values()) <= 64 * 30
        assert sum((abs(v) for v in C.values())) <= 12 * (j + 1)
        assert sum((C[t] * C.get(d - t, 0) for t in C)) == 0
        actual = sum((C[t] * a.get(d - t, 0) for t in C))
        correction = sum((C[t] * (a.get(d - t, 0) - a.get(d, 0)) for t in C))
        assert actual == a.get(d, 0) * sum(C.values()) + correction
        for t in C:
            diff = sum((abs((b[i] if 0 <= i <= j else 0) - (b[i - t] if 0 <= i - t <= j else 0)) for i in range(min(0, t), j + max(0, t) + 1)))
            assert abs(a.get(d - t, 0) - a.get(d, 0)) <= max(map(abs, b)) * diff
            assert diff <= F(2, 64) * 4 * abs(t)
    return {'column_laws': covariance.cache_info().misses, 'prefixes': len(b), 'C(1)': str(sum(C.values())), 'constant_coefficient': str(C[0])}
out = column_test()
count = cases = 0
for d in (5, 13, 17, 29, 37, 41, 53, 61, 73, 89, 97):
    sq = {i * i % d for i in range(1, d)}
    eta = [1 if i in sq or i == 0 else -1 for i in range(d)]
    for a, b in product(range(2), repeat=2):
        for l in range(d):
            if l == 0 and a == b:
                continue
            s = (2 * l + (b - a) * d) % (2 * d)
            s = min(s, 2 * d - s)
            T = sum((eta[r] ** 3 * eta[(r + l) % d] for r in range(d)))
            assert 1 <= s <= d and (T == d and s == d if l == 0 else T == -1 + 2 * eta[l])
            count += 1
# Discrete squared translation penalty for every cut, including lengths shorter than d.
for q in [11, 19, 47, 93]:
    w = [j * (q - j) // q for j in range(q)]
    c = [0] * (2 * q - 1)
    for n in range(q + 1):
        if n:
            for i in range(n - 1):
                c[i + n - 1] += 2 * w[i] * w[n - 1]
            c[2 * n - 2] += w[n - 1] ** 2
        for d in (1, 5, 13, 29, 97):
            shift = [0] * d + c
            penalty = sum(((x - y) ** 2 for x, y in zip(c + [0] * d, shift)))
            assert penalty == 2 * (sum((x * x for x in c)) - sum((x * y for x, y in zip(c, c[d:]))))
            cases += 1
out.update(grid_pairs_by_difference=count, finite_shifts=cases, box_half={})
# Independent box check with a linear traversal at small m and exact bracketing at 10^9.
for m in [512, 2048, 8192, 10 ** 9]:
    v = lambda j: 2 * j ** 3 + j
    if m < 10 ** 9:
        b = next((j for j in range(m + 1) if 2 * v(j) >= v(m)))
    else:
        b = 793700526
    assert 2 * v(b - 1) < v(m) <= 2 * v(b)
    out['box_half'][str(m)] = b
print(json.dumps(out, sort_keys=True))
