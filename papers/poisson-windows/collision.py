"""Rational, independent verification of the five upstream collision coefficients."""
from bisect import bisect_left
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import factorial


def floor_scaled(x, scale):
    return x.numerator * scale // x.denominator


def ceil_scaled(x, scale):
    return -floor_scaled(-x, scale)


def log2_bounds():
    x = F(1,3)
    low = 2 * sum(x**(2*j+1)/(2*j+1) for j in range(18))
    return low, low+2*x**37/(37*(1-x*x))


def exp_bounds(x):
    x = F(x)
    if x < 0:
        a, b = exp_bounds(-x)
        return 1/b, 1/a
    assert x < 64
    term = total = F(1)
    for j in range(1,65):
        term *= x/j
        total += term
    return total, total+term*x/65/(1-x/66)


def signed_tail():
    # For k labelled points of one colour count the possible rounded total
    # by polynomial powers, conditional on that colour's total count k.
    blocks, bins, grid, cap = 7,128,1024,13
    powers = [k**bins for k in range(grid+1)]
    sizes = Counter(bisect_left(powers, (powers[-1]+(1<<i)-1)>>i)
                    for i in range(blocks*bins))
    end = 6*grid
    prev = [1]+[0]*(end-1)
    hist = [prev]
    for _ in range(cap):
        row = [0]*end
        for width,weight in sizes.items():
            for i in range(width,end):
                row[i] += weight*prev[i-width]
        hist.append(row)
        prev = row
    from itertools import accumulate
    pre = [[0,*accumulate(row)] for row in hist]
    alo,ahi = log2_bounds()
    tolerance = ahi/bins+F(1,grid)
    # Remove the common exp(-7/2) from the two coloured Poisson counts.
    weights = [F(1,(4*bins)**k*factorial(k)) for k in range(cap+1)]
    safe = weighted = F(0)
    neutral_prob = exp_bounds(-F(7,2))[0]
    neutral = [neutral_prob*F(7,2)**k/factorial(k) for k in range(35)]
    conditional = [sum(p*max(0,j+n-blocks) for n,p in enumerate(neutral)) for j in range(2*cap+1)]
    for k,row in enumerate(hist):
        for j in range(k+1):
            right = grid*(F(15,16)-max(k,j)*tolerance)
            cutoff = (right.numerator-1)//right.denominator
            count = sum(v*(pre[j][min(end,i+cutoff+1)]-pre[j][max(0,i-cutoff)])
                        for i,v in enumerate(row) if v)
            mass = count*weights[k]*weights[j]*(1 if j==k else 2)
            safe += mass
            weighted += mass*conditional[k+j]
    pref = exp_bounds(-F(7,2))[0]
    p = 1-pref*safe+F(16**2,2*4**blocks)/alo
    q = F(7**8,factorial(7))*exp_bounds(-7)[1]-pref*weighted
    return [F(ceil_scaled(x,10**6),10**6) for x in (p,q)]


@lru_cache(maxsize=None)
def cin(x):
    # Signed terms of integral_0^x (1-cos v)/v dv. From j=93 onward
    # their absolute ratios are <= 40^2/((187)*(188)) < 1.
    x = F(x)
    assert 0 <= x <= 40
    term = total = x*x/4
    for j in range(1,93):
        term = -term*x*x*(2*j)/((2*j+2)**2*(2*j+1))
        total += term
    next_term = -term*x*x*186/(188**2*187)
    scale = 10**13
    return F(floor_scaled(total+next_term,scale),scale), F(ceil_scaled(total,scale),scale)


def fourier():
    alo,ahi = log2_bounds()
    # The rational interval includes log(2) and limits denominator growth.
    lo,hi = F(floor_scaled(alo,10**12),10**12), F(ceil_scaled(ahi,10**12),10**12)
    partitions = 64
    saving = [0]*3
    for i in range(40*partitions):
        a,b = F(i,partitions),F(i+1,partitions)
        # Monotonicity of Cin gives an interval on the whole cell.
        l = 1-(cin(b)[1]-cin(a/2)[0])/lo
        r = 1-max(0,cin(a)[0]-cin(b/2)[1])/hi
        amin,amax = max(F(0), l,-r), min(F(1),max(-l,r))
        exponent = max(0,cin(a/2)[0])/(2*hi)
        term = normalizer = F(1)
        for j in range(1,17):
            term *= exponent/j
            normalizer += term
        for k in range(3):
            saving[k] += floor_scaled(amin**2*(1-amax**k/normalizer),10**12)
    return [F(ceil_scaled(1/(2*lo**2)-F(7*acc,22*partitions*10**12),10**6),10**6) for acc in saving]


def costs(p,q,c2,c3,c4):
    a = log2_bounds()[0]
    low,high = exp_bounds(-F(1,2))
    delta = 2*low-1
    a0 = c4*(1-3*low/2) + high*((c2-c4)/8+(c3-c4)/48+p/(2*a))
    a1 = high*(c4/4+3*(c2-c4)/16+5*(c3-c4)/96+(p+2*q)/(4*a))
    h0 = a0*(1-low)/delta**2+a1/delta
    cost = (1-low)/(2*a*a*delta)
    return h0,cost,4*h0+3*cost
