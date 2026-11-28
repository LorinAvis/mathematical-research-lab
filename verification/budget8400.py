"""Rational certification of the independent stage 56 pointwise estimate."""
import json
from fractions import Fraction as F
from math import comb, factorial, isqrt


SCALE = 10**13


def lower(x):
    return F(x.numerator * SCALE // x.denominator, SCALE)


def upper(x):
    return -lower(-x)


def sqrt_bounds(x):
    k = isqrt((x.numerator * SCALE**2) // x.denominator)
    return F(k, SCALE), F(k+1, SCALE)


def eu(x):
    return exp_bounds(x)[1]


def el(x):
    return exp_bounds(x)[0]


def exp_bounds(x):
    x = F(x)
    if x < 0:
        lo, hi = exp_bounds(-x)
        return lower(1/hi), upper(1/lo)
    folds = 0
    while x > 1:
        folds += 1
        x /= 2
    z = sum(x**k/factorial(k) for k in range(24))
    lo = lower(z)
    hi = upper(z + x**24/factorial(24)/(1-x/25))
    for _ in range(folds):
        lo, hi = lower(lo*lo), upper(hi*hi)
    return lo, hi


def log_unit(x):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    lo = 2*sum(z**(2*j+1)/(2*j+1) for j in range(18))
    tail = 2*z**37/(37*(1-z*z))
    return lower(lo), upper(lo+tail)


A0, LOG_HIGH = log_unit(F(2))


def power(x, p, high=True):
    x, p = F(x), F(p)
    assert x > 0
    k = x.numerator.bit_length() - x.denominator.bit_length()
    if x < F(2)**k:
        k -= 1
    lo, hi = log_unit(x / F(2)**k)
    lo += min(k*A0, k*LOG_HIGH)
    hi += max(k*A0, k*LOG_HIGH)
    return eu(max(p*lo, p*hi)) if high else el(min(p*lo, p*hi))


def su(x):
    return sqrt_bounds(F(x))[1]


def sl(x):
    return sqrt_bounds(F(x))[0]


def moments(rate, n):
    # Moments of 1 + the exponential Poisson integral, via cumulants.
    p = rate/A0
    m = [F(1)]
    for k in range(1, n+1):
        m.append(upper(sum(comb(k-1,j-1)*(int(j == 1)+p/j)*m[k-j]
                           for j in range(1, k+1))))
    return m


def interp(m, s, scale=F(1)):
    k = s.numerator//s.denominator
    x, y = m[k]/scale**k, m[k+1]/scale**(k+1)
    assert y >= x
    return upper(x * power(y/x, s-k))


def birth_tail(rate, last):
    b, p, end = eu(rate), 2*rate, 32
    terms = [p**k/factorial(k) for k in range(51)]
    far = p**51/factorial(51)/(1-p/52)
    tot = sum(b**i*(sum(terms[i+1:])+far)/el(p) for i in range(last+1, end+1))
    i = end+1
    rest = b**i*p**(i+1)/factorial(i+1)/(1-p/(i+2))/(1-b*p/(i+2))
    return upper(tot+rest)


def reverse_constant(l0, l1):
    # Lower iid increments at the lower rate, clipped at 3, for the perpetuity.
    p_lo = [el(-l0)*l0**k/factorial(k) for k in range(3)]
    p_hi = [eu(-l0)*l0**k/factorial(k) for k in range(3)] + [1-sum(p_lo)]
    weights = {F(1): F(1)}
    for _ in range(6):
        out = {}
        for x,w in weights.items():
            for n,p in enumerate(p_hi):
                v = F(1,2) + F(2)**(n-1)*x
                out[v] = out.get(v,F(0)) + w*p
        weights = {x:upper(w) for x,w in out.items()}
    inc = F(0)
    for x,w in weights.items():
        for n,p in enumerate(p_hi):
            y = F(2)**(n-1)*x
            inc += w*p/2/(sl(y+F(1,2))+sl(y))
    rho = eu(l1*(su(2)-1))/sl(2)
    assert rho < 1
    h_a = su((inc/(1-rho))**2-1)
    # A return after k steps is Poisson(lambda k)=2k. Chernoff for k beyond 20.
    g = 1+sum(eu(-l0*k)*(l1*k)**(2*k)/factorial(2*k) for k in range(1,21))
    rz = eu(l1)/4
    g += rz**21/(1-rz)
    h = g*eu(-l0)*(l1/sl(2)+(su(2)+l1)*h_a)
    assert h_a < F("4.05") and g < F("1.207") and h < F("5.4")
    return dict(green=upper(g),root_moment=upper(h_a),reverse=upper(h))


def compute():
    l0,l1 = F(".73744"),F(".73745")
    e0,e1 = F(".30456460"),F(".30456461")
    assert 2*e0+eu(-e0)-1 < A0/2
    assert 2*e1+el(-e1)-1 > LOG_HIGH/2
    assert l0 < el(-e1) < eu(-e0) < l1
    p0,p1 = F(".43939"),F(".43940")
    assert p0 < e0/LOG_HIGH < e1/A0 < p1
    theta0,theta1 = F(".56135610"),F(".56135611")
    assert 2*theta0+eu(-theta0)-1 < A0
    assert 2*theta1+el(-theta1)-1 > LOG_HIGH
    gamma0 = F(".80986")
    assert gamma0 < theta0/LOG_HIGH
    reverse = reverse_constant(l0,l1)
    H = F("5.4")
    u0,u1 = exp_bounds(F(-1,2))
    m0,m1 = moments(F(1),13),moments(l1,9)
    g1 = F("2.437")
    # For S<1 the positive-part logarithm is covered by the separate 1.
    g2 = 2*su(1+interp(m0,3/A0,F(2)))
    g15 = power(g1*g2**2,F(1,3))
    G1 = 2*interp(m1,l1/A0)
    G15 = 2*power(interp(m1,(power(2,F(3,2))-1)*l1/A0),F(2,3))
    K1 = (4+2*((2*l1)**2+4*l1/3))/A0
    K2 = su(16+12*((2*l1)**3+3*(2*l1)*(4*l1/3)+8*l1/7))/A0
    fixed = 8
    r = F(2)**(1-fixed)*(fixed+2)
    tq, tp = birth_tail(l1,fixed), birth_tail(F(1),fixed)
    ug = 2*interp(m1,l1/A0)*power(1-r/2,-l1/A0)+tq
    uh = g1*power(1-r,-1/A0)+tq
    early = su((1-u0)*sum((2*u1)**j for j in range(fixed)))
    eg = 2*su(interp(m0,3/A0)*power(1-r/2,-3/A0))*early
    eh = g2*power(1-r,F(-3,2)/A0)*early
    eg += tp/sl(1-2/el(1))
    eh += tp/sl(1-2/el(1))
    X, invX = F("2.553"),F("3.07")
    span = F("1.446179")  # d>=9 gives l>=4.
    nu = su(2)*l1
    c0 = (1-u0)/(2*A0*(2*u0-1))
    inner,edge,overlap = nu*su(2*c0*X),su(span+1/(2*A0)),su(X/A0)
    log_coeff = 1/sl(1-1/(2*A0))
    w_deep,w_low = F("2.14"),F("1.29")
    B = log_coeff*(inner+edge*su(G1*K1)+overlap*nu*H*(ug/w_deep+w_deep)/2)
    A = 2*su(invX)*(inner*su(g1)+edge*su(G15*g15*K2)
                     +overlap*nu*H*(ug/w_low+w_low*uh)/2)
    B1 = log_coeff*overlap*eg/(2*w_deep)
    A1 = 2*su(invX)*overlap*(eg/w_low+w_low*eh)/2
    raw = dict(main_physical=A,main_log=B,fast_physical=A1,fast_log=B1)
    bounds = [F(244),F(72),F(229),F(51)]
    assert all(x<=y for x,y in zip((A,B,A1,B1),bounds)), [float(v) for v in (A,B,A1,B1)]
    A,B,A1,B1=bounds
    # Crossing point of A sqrt(t) and B. Both positive geometric branches.
    g_main = 1/(power(2,F(1,2)-p1,False)-1)+1/(1-power(2,-p0))
    main = B*power(A/B,2*p1)*g_main
    g_far = 1+1/(1-power(2,-gamma0))
    b = F(1,2)-p1
    L = F(34)
    assert L*b*A0>1
    T = (B/A)**2
    assert T < F(1,8)
    # x 2^(-b x) and 2^(-b x) decrease beyond L.
    norm_fast = power(2,-b*L)*(A1*(L-2)+B1*A/B/(1-1/sl(2)))
    assert (L-2)*b*A0 > 1
    far = 274*g_far*power(2,-L*(gamma0/(1+gamma0)-p1))
    shallow = (274*(2**9-1)+F("7.5"))*power(2,-L*(1-p1))
    small = main+norm_fast+far+shallow
    larger = 3675*power(2,L*(p1-F(".40493")))
    assert max(small,larger)<8400
    z0,z1=e0/theta1,e1/theta0
    assert F(1,2)<z0<z1<F(3,4)
    layer_far=274*su(274)/10**6*power(F(10**12*273,274**2),z1)
    assert layer_far<F("697.875") and A+A1+layer_far<1171 and B+B1<=123
    assert power(2,8*p1)*su(274)<1171 and power(2,8*p1)<123
    return dict(roots=dict(eta=[str(e0),str(e1)],alpha=[str(p0),str(p1)]),
                reverse=reverse, marks=dict(G1=G1,G15=G15,g2=g2,g15=g15,K1=K1,K2=K2,
                    tail_q=tq,tail_p=tp,ug=ug,uh=uh,eg=eg,eh=eh),
                raw_per_depth=raw,
                per_depth=dict(main_physical=A,main_log=B,fast_physical=A1,fast_log=B1),
                all_depths=dict(physical_far=layer_far,physical_constant=1171,log_constant=123),
                aggregate=dict(main=main,fast=norm_fast,far=far,shallow=shallow,
                               small=small,larger=larger,global_constant=8400))


def display(obj):
    if isinstance(obj,F):
        val = -((-obj.numerator*10**6)//obj.denominator)
        return f"{val//10**6}.{val%10**6:06}"
    if isinstance(obj,dict):
        return {k:display(v) for k,v in obj.items()}
    return obj


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print(json.dumps(display(compute()), indent=2))
