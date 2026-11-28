"""Independent rational check of the final depth summation for the 7900 bound."""
from fractions import Fraction as Q
from math import factorial
import json


def exp_bounds(x):
    if x < 0:
        low, high = exp_bounds(-x)
        return 1/high, 1/low
    if x > 1:
        low, high = exp_bounds(x/2)
        return low*low, high*high
    n = 21
    low = sum(x**k/factorial(k) for k in range(n))
    return low, low + x**n/factorial(n)/(1-x/(n+1))


def ln_two():
    x = Q(1,3)
    n = 25
    low = 2*sum(x**(2*i+1)/(2*i+1) for i in range(n))
    return low, low + 2*x**(2*n+1)/((2*n+1)*(1-x*x))


def pow_two(exponent):
    a, b = ln_two()
    first, last = sorted((a*exponent, b*exponent))
    return exp_bounds(first)[0], exp_bounds(last)[1]


def upward(x):
    digits = 10**6
    integer = -((-x.numerator*digits)//x.denominator)
    return f"{integer//digits}.{integer%digits:06d}"


def certify():
    a, _ = ln_two()
    lo, hi = Q("0.43939"), Q("0.43940")
    beta_lo, gamma_lo = Q("0.40493"), Q("0.80986")
    b = Q(1,2)-hi
    # Enclose root parameters independently, with no floating-point operations.
    for x,r,which in [(lo,Q(1,2),-1),(hi,Q(1,2),1),(gamma_lo,Q(1),-1)]:
        a0,a1 = ln_two()
        lower = 2*x*a0 + exp_bounds(-x*a1)[0]-1-r*a1
        upper = 2*x*a1 + exp_bounds(-x*a0)[1]-1-r*a0
        assert (upper < 0 if which < 0 else lower > 0)
    assert gamma_lo/2 == beta_lo
    A,B,Ap,Bp = map(Q,(244,72,229,51))
    assert (B/A)**2 < Q(1,8)
    main = Q("5707.186474")    # Outward bound in the independently replayed row budget.
    split = Q(32)
    old = 3675*pow_two(split*(hi-beta_lo))[1]
    k = b*a
    # sup of (L-11)2^{-b L} on L>=32 is no larger than its global positive maximum.
    fast_head = Ap*pow_two(-11*b)[1]/(exp_bounds(Q(1))[0]*k)
    fast_tail = Bp*A/B*pow_two(-split*b)[1]/(1-pow_two(Q(-1,2))[1])
    gap = gamma_lo/(1+gamma_lo)-hi
    assert gap>0
    far = 274*(1+1/(1-pow_two(-gamma_lo)[1]))*pow_two(-split*gap)[1]
    initial = (274*(2**9-1)+Q("7.5"))*pow_two(-split*(1-hi))[1]
    new = main+fast_head+fast_tail+far+initial
    assert old < 7895 and new < 7889 and max(old,new) < 7900
    deep_coefficient = Bp*A/B/(1-pow_two(Q(-1,2))[1])
    c = Q("0.042")
    assert b*a > c and deep_coefficient < Q("591.894978") < 600
    stationary = 1/c+11-Q(600,229)
    assert stationary > split
    submitted_fast = (229*(stationary-11)+600)*exp_bounds(-c*stationary)[1]
    assert submitted_fast < Q("1410.714133") < 1412
    assert far < Q("762.392828") and initial < Q("0.557135")
    assert main+submitted_fast+far+initial < 7886 and 5708+1412+765+1==7886
    return dict(statement="|R(v)| <= 7900 v^alpha for every 0<v<1",
                split_log2_inverse=32,large_thresholds=upward(old),small_thresholds=upward(new),
                submitted_derivation=dict(deep_fast_coefficient=upward(deep_coefficient),
                    maximizing_L=upward(stationary),fast_cost=upward(submitted_fast),
                    small_thresholds=upward(main+submitted_fast+far+initial),adopted_small_thresholds=7886),
                small_threshold_terms={key:upward(val) for key,val in
                [("main",main),("fast_head",fast_head),("fast_tail",fast_tail),("far",far),("initial",initial)]},
                adopted_constant=7900)


if __name__=="__main__":
    if not __debug__: raise RuntimeError("Enable assertions for certification")
    print(json.dumps(certify(),indent=2))
