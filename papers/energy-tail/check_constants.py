"""Rational enclosures used in the paper. Python 3, standard library only."""

from fractions import Fraction as F
from math import factorial


def log_two():
    # 2 atanh(1/3), with a geometric majorant for the positive tail.
    z = F(1, 3)
    n = 22
    lo = 2 * sum(z ** (2*j + 1) / (2*j + 1) for j in range(n))
    return lo, lo + 2 * z**(2*n + 1) / ((2*n + 1) * (1-z*z))


def arctan(z):
    n = 24
    lo = sum((-1)**j * z**(2*j + 1) / (2*j + 1) for j in range(n))
    return lo, lo + z**(2*n + 1) / (2*n + 1)


def exp_negative(z):
    # z lies in [0,1]. The alternating Taylor bounds have known signs.
    if not 0 <= z <= 1:
        raise ValueError("the alternating bounds require 0 <= z <= 1")
    lo = sum((-z)**j / factorial(j) for j in range(24))
    return lo, lo + z**24/factorial(24)


def check():
    a_lo, a_hi = log_two()
    n = 256
    h = sum(F(1, i) for i in range(1, n+1))
    # Euler--Maclaurin for the digamma function on the positive axis.
    # After the 1/(12 n^2) correction the error is in [-1/(120 n^4), 0].
    ga_lo = h - 8*a_hi - F(1, 2*n) + F(1, 12*n*n) - F(1, 120*n**4)
    ga_hi = h - 8*a_lo - F(1, 2*n) + F(1, 12*n*n)
    e_lo = exp_negative(ga_hi)[0]
    e_hi = exp_negative(ga_lo)[1]
    p_lo, p_hi = arctan(F(1,5))
    q_lo, q_hi = arctan(F(1,239))
    pi_lo, pi_hi = 16*p_lo-4*q_hi, 16*p_hi-4*q_lo
    d_lo, d_hi = e_lo/pi_hi, e_hi/pi_lo
    mu_lo, mu_hi = 1-a_hi, 1-a_lo
    k_lo, k_hi = d_lo/mu_hi, d_hi/mu_lo
    facts = {
        "printed_interval": F("0.5824228848") < k_lo < k_hi < F("0.5824228849"),
        "d1_bound": d_hi < F(1,5),
        "mean_drift": mu_lo > F(3,10),
        "negative_half_line": F(2) < F(17,12)**2 and 1/(1-F(17,18)) == 18,
        "truncated_mean": d_hi*(1/mu_lo-1) + F(1,2) < 1 and d_hi/mu_lo < 1,
        "error_integral": 2/mu_lo < 18,
    }
    if not all(facts.values()):
        raise ArithmeticError(facts)
    print("0.5824228848 < k < 0.5824228849")
    for name in facts:
        print(f"{name}: passed")


if __name__ == "__main__":
    check()
