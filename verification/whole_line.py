"""Exact finite tests of reductions in the whole-line note."""
from fractions import Fraction as F
import json

h = F(3, 2)
k = h*h/2
assert k == F(9, 8)
steps = 0
for n in range(101, 201):
    t = F(1, n)
    lower_chord = h*t - t*t/2
    # Unit-normalized, zero-remainder instance of the chord argument.
    assert (lower_chord - t*t/2)/t == h-t
    steps += 1
grid = 0
for i in range(81):
    v = F(i, 16)
    assert k - (h*v - v*v/2) == (v-h)**2/2
    for p in (2, 3, 11):
        for a in (F(2, 3), F(7, 10)):
            H = F(9, 4)
            N = a*H**2
            q = p+v*H
            assert a*(p*q - q*q/2 - F(p*p, 2)) == -v*v*N/2
            grid += 1
for n in range(1, 513):
    hits = sum(x & (x-1) == 0 for x in range(n, 2*n+1))
    assert 1 <= hits <= 2
print(json.dumps(dict(chords=steps, markov_cases=grid, sparse_windows=512,
                      slope=str(h), gap=str(k)), indent=2))
