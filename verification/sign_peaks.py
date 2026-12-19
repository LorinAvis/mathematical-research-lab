"""Adversarial exact tests, including non-unimodular complex prefixes. Integer arithmetic."""
import json
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
from math import isqrt
from itertools import product
from functools import lru_cache
from collections import Counter
N = 6
scale = 10 ** 9

def mul(z, w):
    return (z[0] * w[0] - z[1] * w[1], z[0] * w[1] + z[1] * w[0])

def cj(z):
    return (z[0], -z[1])

def sub(x, y):
    return (x[0] - y[0], x[1] - y[1])

def mag(z):
    return z[0] ** 2 + z[1] ** 2

def modnorm(c):
    return sum((mag(z) for z in c))

def pair(c, v):
    return sum((z[0] * w[0] + z[1] * w[1] for z, w in zip(c, v)))

def corr(c):
    # Zero padding to at least 4N+1 output entries includes both signs of every possible lag.
    y = [(0, 0)] * (4 * N + 1)
    for h in range(len(c)):
        a = b = 0
        for j in range(h, len(c)):
            u, v = mul(c[j], cj(c[j - h]))
            a += u
            b += v
        y[2 * N + h] = (a, b)
        y[2 * N - h] = (a, -b)
    return y

@lru_cache(None)
def data(c):
    X = corr(c)
    t = [[0, 0] for i in range(2 * len(c) - 1)]
    for i, z in enumerate(c):
        for j, w in enumerate(c):
            u, v = mul(z, w)
            t[i + j][0] += u
            t[i + j][1] += v
    B = corr(t)
    assert modnorm(X) == B[2 * N][0]
    return (X, B, modnorm(X))
O = (1, 0)
I = (0, 1)
Z = (0, 0)

def test(p, w, counters, unit):
    x, a, ap = data(p)
    r, _, t = data(w)
    y, b, aq = data(p + w)
    n = len(p)
    k = len(w)
    m = n + k
    H = [sub(q, h) for q, h in zip(y, x)]
    G = [sub(q, h) for q, h in zip(b, a)]
    D = modnorm(H)
    J = pair(y, r)
    T = t
    assert D == 2 * J - T == aq - modnorm([sub(q, h) for q, h in zip(y, r)])
    assert D <= aq - x[2 * N][0] ** 2
    assert J ** 2 <= aq * T
    delta2 = max(map(mag, G))
    assert delta2 <= D * (2 * (ap + aq) - D)
    A = max(ap, aq)
    # Unsquared condition is automatic whenever J>=A.
    if J < A:
        assert ((A - J) ** 2 + A * A) ** 2 <= A * A * (4 * A * A - delta2)
    if unit:
        B = A - n * n
        e = (m + n) * k
        j = J - m * k
        v = T - k * k
        centered = max((mag(sub(g, mul((m + n, 0), h))) for g, h in zip(G, H)))
        assert max(map(mag, H)) <= k * k
        assert centered <= D * (2 * (ap + aq) - D - (m + n) ** 2)
        assert D == 2 * j - v + e and j * j <= (aq - m * m) * v
        assert (j - B) ** 2 <= B * (B - D + e)
        assert max(0, (B - j) ** 2 + B ** 2 - B * e) ** 2 <= B ** 2 * (4 * B ** 2 - centered)
        counters['unit-centered'] += 1
    energy = r[2 * N][0]
    assert energy <= k
    M = aq * scale
    for L in range(1, N + 3):
        if L > 1:
            M += 2 * isqrt(mag(b[2 * N + L - 1]) * scale ** 2)
        blocks = (k + L - 1) // L
        assert J ** 2 * scale <= energy ** 2 * blocks * M
        assert delta2 ** 2 * scale <= 64 * A ** 2 * M * k ** 2 * blocks
        counters['widths'] += 1
    counters['pairs'] += 1
    if any((mag(z) > 1 for z in p)):
        counters['unbounded-prefix-test'] += 1

def run():
    out = Counter()
    for q in product((O, I, (-1, 0), (0, -1)), repeat=N):
        for n in range(1, N):
            test(q[:n], q[n:], out, True)
    for p in product((Z, O, (3, -2), (-1, 2), (6, 0)), repeat=3):
        for w in product((O, I, Z, (-1, 0), (0, -1)), repeat=3):
            test(p, w, out, False)
    # Disjoint but interlaced frequencies.
    x, _, _ = data((O, Z, O))
    y, _, _ = data((O, O, O))
    r, _, t = data((Z, O))
    D = modnorm([sub(q, h) for q, h in zip(y, x)])
    assert D == 9 and 2 * pair(y, r) - t == 5
    out['interlaced'] = {'D': D, '2J-T': 2 * pair(y, r) - t}
    # Scalar relaxation of R2, including the top endpoint delta^2=3a^2.
    count = 0
    for A in range(1, 151):
        for J in range(2 * A + 1):
            D = (2 * A * J - J * J) // A
            delta2 = D * (4 * A - D)
            assert 0 <= D <= A and 0 <= delta2 <= 3 * A * A
            if J <= A:
                assert ((A - J) ** 2 + A * A) ** 2 <= A * A * (4 * A * A - delta2)
            if J == A:
                assert delta2 == 3 * A * A
            count += 1
    out['scalar_boundary_tests'] = count
    print(json.dumps(dict(out), sort_keys=True))
if __name__ == '__main__':
    run()
