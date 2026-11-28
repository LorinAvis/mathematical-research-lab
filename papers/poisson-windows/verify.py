"""Reproduce the numerical bounds in the paper. Uses only Python's standard library."""
import argparse
import json
import sys
from fractions import Fraction as F
from math import factorial
from pathlib import Path

sys.dont_write_bytecode = True
import collision
import conditional_budget as bud
from hermite import polynomial_upper


def root_interval(r, low, high, digits=12):
    """Enclose the positive solution of 2 theta + exp(-theta) - 1 = r log 2."""
    scale = 10**digits
    left, right = int(low*scale), int(high*scale)
    while right-left > 2:
        mid = (left+right)//2
        x = F(mid, scale)
        lower, upper = bud.exp_bounds(-x)
        if 2*x+upper-1 < r*bud.A0:
            left = mid
        elif 2*x+lower-1 > r*bud.LOG_HIGH:
            right = mid
        else:
            # Adjacent grid values straddle a numerical interval.
            left, right = mid-1, mid+1
    lo, hi = F(left,scale), F(right,scale)
    assert 2*lo+bud.eu(-lo)-1 < r*bud.A0
    assert 2*hi+bud.el(-hi)-1 > r*bud.LOG_HIGH
    return lo, hi


def dickman_at_one(x, bins=650):
    """Enclose prod (1+x/j) exp(-x/j) via a decreasing integral tail."""
    # Work with f(s)=x/s-log(1+x/s), decreasing and positive.
    total_lo = total_hi = F(0)
    for j in range(1,bins+1):
        argument = 1+x/j
        if argument > 2:
            l,u = bud.log_unit(argument/2)
            l,u = l+bud.A0,u+bud.LOG_HIGH
        else:
            l,u = bud.log_unit(argument)
        total_lo += x/j-u
        total_hi += x/j-l
    def tail_integral(cut, upper):
        l,u = bud.log_unit(1+x/cut)
        return (cut+x)*(u if upper else l)-x
    total_lo += tail_integral(bins+1,False)
    total_hi += tail_integral(bins,True)
    return bud.el(-total_hi), bud.eu(-total_lo)


def outer_inverse():
    theta = 1/bud.LOG_HIGH, 1/bud.A0
    e = bud.exp_bounds(F(1))
    # p_x decreases in x; bound each endpoint in the safe direction.
    prob = dickman_at_one(theta[0])[1]
    mean = dickman_at_one(theta[1]/2)[0]
    assert prob < F(".34030") and mean > F(".72238")
    moment = polynomial_upper(theta,e)[1]
    assert moment < F("3.764538")
    lo,hi = theta
    correction = hi/(2*(1+hi))-lo*(lo-1)/(4*(1+hi)*(2+hi))
    bound = 2*(moment/e[0]+prob*correction)-mean**2
    assert bound < F("2.437")
    return bound


def inner_inverse(full):
    claimed = [F(x,10**6) for x in (138232,214992,658718,520148,439029)]
    if full:
        computed = [*collision.signed_tail(),*collision.fourier()]
        assert all(0 <= x <= y for x,y in zip(computed,claimed))
    h0 = collision.costs(*claimed)[0]
    assert h0 <= F("2.0458770671")
    # The root is bracketed using the increasing function 4b-exp(b-1).
    r0,r1 = F(".10182843109"),F(".10182843110")
    assert 4*r0 < bud.el(r0-1) and 4*r1 > bud.eu(r1-1)
    u0,u1 = bud.exp_bounds(F(-1,2))
    a = bud.A0
    c2,c3,c4=claimed[2:]
    b0 = u1/(8*a*a)+u1*c2/8+u1*c3/48+c4*(1-79*u0/48)
    b1 = u1*(1-r0)*bud.eu((r1-1)/2)/(8*a*a)
    value = h0+b0/(2*u0-1)+b1/(bud.el(r0/2-1)/(r1/2)-1)
    assert value < F("3.069075")
    return value


def count_tail(rate, cap):
    """Upper bound on P(Poisson(rate)>cap), including its positive tail."""
    if cap < 0:
        return F(1)
    term = rate**(cap+1)/factorial(cap+1)
    total = term
    for k in range(cap+2,cap+20):
        term *= rate/k
        total += term
    total += (term*rate/(cap+20))/(1-rate/(cap+21))
    return bud.eu(-rate)*total


def marked(rate, weighted=False):
    """Compute the three positive sums for the first-order overlap costs."""
    e0 = bud.el(1)
    b = bud.eu(rate)
    ratio = F(2)/e0
    B=J=Jp=F(0)
    for i in range(3,36):
        cap = -1 if i==3 else (2 if i==4 else i)
        row = b**i*count_tail(2*rate,cap)
        B += row
        J += row*(1-ratio**i)/(1-ratio)
        if i>=4:
            Jp += row*ratio**(i-1)
    i=36
    # Use P(X>i)<=s^(i+1)/((i+1)! (1-s/(i+2))); its ratios decrease.
    s=2*rate
    rem=b**i*s**(i+1)/factorial(i+1)/(1-s/(i+2))/(1-b*s/(i+2))
    return (B+rem,J+rem/(1-ratio),Jp+rem) if weighted else B+rem


def low_order():
    a=bud.A0
    theta0,theta1=root_interval(F(1),F(0),F(1))
    k0,k1=bud.el(-theta1),bud.eu(-theta0)
    u0,u1=bud.exp_bounds(F(-1,2))
    r0,r1=F(".231"),F(".235")
    assert 2*r0<bud.el(r0-1) and 2*r1>bud.eu(r1-1)
    span=(1+(1-r0)*r1**4)/a
    assert (2-r0)/a<F("2.553") and span<F("1.446179")
    X=F("2.553")
    ordinary,J,Jp=marked(F(1),True)
    target=marked(k1)
    assert 2*F("3.069075")*ordinary<274
    assert target<F("6.64") and J<F("115.1") and Jp<F("8.5")
    e0,e1=bud.exp_bounds(F(-1))
    early=(1-e0)*J+e1*Jp
    assert early<76
    z=k1/a
    second=(1+z)**2+z/2
    third=(1+z)**3+3*(1+z)*z/2+z/3
    assert 3*k1/a<F(5,2)
    G2=2*bud.su(bud.su(second*third))
    K2=bud.su(16+12*((2*k1)**3+3*(2*k1)*(4*k1/3)+8*k1/7))/a
    assert G2<F("4.77") and K2<F("12.34")
    c0=(1-u0)/(2*a*(2*u0-1))
    relative=(span+1/(2*a))*F("4.77")*F("12.34")
    relative+=X/a*76/(2*k0)**9 + X/a*(1-u0)*2*k1*target/(2*u0-1)
    relative+=2*c0*X*2*k1
    assert relative<273 and 2*bud.eu(8*theta1)<273
    return dict(first_window_inverse=2*F("3.069075")*ordinary,
                relative_large_depth=relative, relative_all_depths=273)


def frequency(bound):
    alpha0,alpha1=[F(x) for x in bound["roots"]["alpha"]]
    b=F(1,2)-alpha1
    gamma0=F(".80986")
    beta0=F(".40493")
    main=bound["aggregate"]["main"]
    T=F(72,244)**2
    assert T<F(1,8)
    split=32
    old=3675*bud.power(2,split*(alpha1-beta0))
    head=229*bud.power(2,-11*b)/(bud.el(1)*b*bud.A0)
    tail=51*F(244,72)*bud.power(2,-split*b)/(1-bud.power(2,F(-1,2)))
    far=274*(1+1/(1-bud.power(2,-gamma0)))*bud.power(2,-split*(gamma0/(1+gamma0)-alpha1))
    start=(274*(2**9-1)+F("7.5"))*bud.power(2,-split*(1-alpha1))
    new=main+head+tail+far+start
    assert old<7895 and new<7889
    return dict(large_thresholds=old,small_thresholds=new,all_thresholds=7900)


def main():
    args=argparse.ArgumentParser(description=__doc__)
    args.add_argument("--full", action="store_true",
                      help="also regenerate the signed-count and Fourier grids")
    args.add_argument("--output", type=Path, help="save the same JSON to this file")
    parsed=args.parse_args()
    if not __debug__:
        raise RuntimeError("The numerical certificate requires enabled assertions.")
    roots={}
    for key,r in (("alpha",F(1,2)),("xi_2",F(3,4)),("gamma",F(1))):
        l,h=root_interval(r,F(0),F(1))
        roots[key]=[str(l/bud.LOG_HIGH),str(h/bud.A0)]
    base=low_order()
    base["whole_line_inverse"]=inner_inverse(parsed.full)
    base["outer_inverse"]=outer_inverse()
    row=bud.compute()
    result=dict(exponent_fraction_intervals=roots, low_order=base,
                signed_count_and_fourier_grid=("recomputed" if parsed.full else "using recorded upper bounds"),
                row_budget=row["raw_per_depth"], transition_at_34=row["aggregate"],
                transition_at_32=frequency(row))
    receipt=json.dumps(bud.display(result),indent=2)
    if parsed.output is not None:
        parsed.output.write_text(receipt+"\n",encoding="utf8")
    print(receipt)


if __name__=="__main__":
    main()
