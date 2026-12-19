"""Independent ET-S1 check. Python >=3.11. Rational midpoint quadrature.
Analytic remainders and upstream hypotheses are in ../proofs/energy-second-order.md.
"""
from fractions import Fraction as F
import json
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
from math import factorial as fac, lcm

def E(n, x):
    return sum((x ** i / fac(i) for i in range(n + 1)))

def atan(n, x):
    return sum(((-1) ** i * x ** (2 * i + 1) / (2 * i + 1) for i in range(n + 1)))
A, G, P = (F(13863, 20000), F(1443, 2500), F(6283, 2000))
assert E(7, A) > 2
assert 4 * (atan(5, F(1, 2)) + atan(3, F(1, 3))) - P == F(442531, 10777536000)
y = F(1, 4)
assert F(25, 12) - 2 * A - (y / 2 - y * y / 12 + y ** 4 / 120) - G == F(7, 768000)
D = F(17873, 100000)
assert 1 / (P * E(6, G)) < D
K = D / (1 - A)
b = F(1, 2) + A * K
assert b * (1 / (1 - A) + A * A / (2 * (1 - A) ** 2)) == F(242738012558531831, 46227282670600000) < F('5.251')
assert (b + K) / (1 - A) == F(912083399, 188313845) < F('4.844')
# Crude independent bounds on pi and exp(-gamma/2).
pl = 4 * (atan(23, F(1, 2)) + atan(23, F(1, 3)))
ph = 4 * (atan(24, F(1, 2)) + atan(24, F(1, 3)))
a = sum((F(2, (2 * i + 1) * 3 ** (2 * i + 1)) for i in range(20)))
ah = a + F(9, 4 * 41 * 3 ** 41)
H = sum((F(1, j) for j in range(1, 257)))
x = F(1, 256)
ga = H - 8 * ah - x / 2 + x * x / 12 - x ** 4 / 120
gb = H - 8 * a - x / 2 + x * x / 12
assert 0 < ga < gb < 1
zl, zh = (E(15, -gb / 2), E(16, -ga / 2))
kl, kh = (zl * zl / ph / (1 - a), zh * zh / pl / (1 - ah))
# midpoint grid on [0,64]. Compute log psi via an integer Horner evaluation.
T, m, N = (64, 4096, 128)
q = 2 * m // T
den = [4 * j * fac(2 * j) for j in range(1, N + 1)]
L = lcm(*den)
poly = [0] + [(-1) ** j * (L // den[j - 1]) * q ** (2 * (N - j)) for j in range(1, N + 1)]
scale = 10 ** 15
div = L * q ** (2 * N)
assert F(T ** (2 * N + 2), 4 * (N + 1) * fac(2 * N + 2)) < F(1, scale)
assert F(2 * 4 ** 49, fac(49)) < F(1, scale)
tot = 0
for i in range(m):
    X = (2 * i + 1) ** 2
    val = 0
    for c in reversed(poly):
        val = X * val + c
    # round polynomial down to mesh 1/scale, log error <=2/scale
    v = val * scale // div
    assert -4 * scale <= v <= 0
    # Horner for sum_{j=0}^48 (v/scale)^j/j!
    b0 = scale
    for j in range(48, 0, -1):
        b0 = scale + v * b0 // (scale * j)
    # error propagation <=exp(4)/scale, plus log and series errors
    tot += b0
mid = F(T * tot, m * scale)
err = F(T ** 3, 96 * m * m) + F(T * 64, scale)
# Tail using only linear terms in exp(Ci/2). See ET-N.
coslo = sum((F((-1) ** i * T ** (2 * i), fac(2 * i)) for i in range(128)))
coshi = coslo + F(T ** 256, fac(256))
assert -1 < coslo < coshi < 1
tail = F(5, 2 * 8 ** 5) + F(4, 5 * 8 ** 5) + F(64, 63 * 3 * 8 ** 3)
lo = (zl * (16 - coshi / (2 * 8 ** 3) - tail) - mid - err) / ph
hi = (zh * (16 - coslo / (2 * 8 ** 3) + tail) - mid + err) / pl

def bounds(l, u):
    return [10 ** 9 * l // 1, -(-10 ** 9 * u // 1)]
assert 0 < lo < hi and 0 < kl < kh
assert F('0.064383890') <= lo * kl < hi * kh <= F('0.064655969')
assert (F(1, 2) + ah * kh) * (1 / (1 - ah) + ah ** 2 / (2 * (1 - ah) ** 2)) < F('5.250694')
assert (F(1, 2) + ah * kh + kh) / (1 - ah) < F('4.843129')
assert F(32, 27) * kh ** 2 < F('0.634062') ** 2
print(json.dumps({'ET-1_upper': '5.251', 'ET-3_upper': '0.634062', 'unit': '1e-9', 'd_star': bounds(lo, hi), 'k_d_star': bounds(kl * lo, kh * hi), 'midpoints': m, 'cutoff': T}, sort_keys=True))
