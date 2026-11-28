"""Enclose the true-model exponents and Hausdorff dimension bounds by rational intervals."""
import json
from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as Q
from math import factorial
from pathlib import Path


def log2_interval():
    z = Q(1, 3)
    n = 36
    lower = 2 * sum(z ** (2*j+1) / (2*j+1) for j in range(n))
    tail = 2 * z ** (2*n+1) / ((2*n+1) * (1-z*z))
    return lower, lower + tail


def exp_minus(x):
    assert 0 <= x <= 1
    degree = 28
    upper = sum((-x)**k / factorial(k) for k in range(degree+1))
    return upper - x**(degree+1) / factorial(degree+1), upper


def solve(r, a):
    lo, hi = Q(0), Q(1)
    for _ in range(68):
        mid = (lo+hi)/2
        e0, e1 = exp_minus(mid)
        if 2*mid+e1-1 <= r*a[0]:
            lo = mid
        else:
            assert 2*mid+e0-1 >= r*a[1]
            hi = mid
    z = lo/a[1], hi/a[0]
    rate = exp_minus(hi)[0], exp_minus(lo)[1]
    derivative = 1/(2-rate[0]), 1/(2-rate[1])
    return z, derivative


def ratio(x, y):
    assert x[0] > 0 and y[0] > 0
    return x[0]/y[1], x[1]/y[0]


def display(interval):
    def fmt(x, direction):
        with localcontext() as ctx:
            ctx.prec = 120
            y = Decimal(x.numerator)/Decimal(x.denominator)
            return str(y.quantize(Decimal("0.00000000000001"), rounding=direction))
    return [fmt(interval[0], ROUND_FLOOR), fmt(interval[1], ROUND_CEILING)]


def run():
    a = log2_interval()
    alpha, derivative_a = solve(Q(1,2), a)
    xi, _ = solve(Q(3,4), a)
    gamma, derivative_g = solve(Q(1), a)
    interp = tuple((gamma[i]+alpha[i])/2 for i in range(2))
    beta = tuple(t/2 for t in gamma)
    assert xi[0] > interp[1] and alpha[0] > beta[1]
    ratio_1 = ratio(gamma, alpha)
    ratio_2 = ratio(derivative_a, tuple(2*t for t in alpha))
    old_dim = (2-ratio_1[1], 2-ratio_1[0])
    dim = (1-ratio_2[1], 1-ratio_2[0])
    s0 = (gamma[0]-derivative_g[1]/2, gamma[1]-derivative_g[0]/2)
    assert 0 < dim[0] < dim[1] < old_dim[0] < old_dim[1] < 1
    assert alpha[1] < s0[0] < s0[1] < gamma[0]
    sf = tuple(t/(1+t) for t in gamma)
    assert sf[0] > alpha[1]
    return {"method":"rational log series with remainder, alternating exponential, certified bisection; outward decimal endpoints",
            "alpha":display(alpha),"beta":display(beta),"gamma":display(gamma),"xi_2":display(xi),
            "linear_interpolation_p2":display(interp),"old_dimension_at_alpha":display(old_dim),
            "new_dimension_at_alpha":display(dim),"last_improvement_s":display(s0),
            "far_first_moment_exponent":display(sf)}


if __name__ == "__main__":
    if not __debug__: raise RuntimeError("Assertions must be active")
    print(json.dumps(run(), ensure_ascii=False, indent=2))
