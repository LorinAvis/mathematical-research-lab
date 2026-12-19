"""Finite identities only. Integrate the phase by exact bin probabilities."""
from fractions import Fraction as Q
from itertools import product
from math import ceil, factorial
import json

def require(ok, what):
    if not ok:
        raise ValueError(what)

def stopped():
    # q^(-d) is the likelihood ratio on the first reach, independent of overshoots of counts.
    n = tests = 0
    for j in range(7):
        for path in product(range(4),repeat=j):
            n += 1
            hits = {0:0}
            depth = 0
            for t,c in enumerate(path,1):
                depth += 1-c
                hits.setdefault(depth,t)
            for d, t in hits.items():
                if d < 0:
                    continue
                for q in (Q(1,2),Q(3,4),Q(27,64)):
                    # likelihood factor in one block is exp(rho-nu)*q^c=q^(c-1)
                    ratio=Q(1)
                    for k in path[:t]:
                        ratio *= q**(k-1)
                    require(ratio == q**(-d),'stopped ratio')
                    tests += 1
    return {'paths':n,'reach_checks':tests}

def sum_threshold():
    # p_d denotes the exact probability of strict exceedance. Continue with p_d=0.
    n=0
    for q in (Q(1,2),Q(8,9),Q(31,32)):
        for p in product((Q(0), Q(1,3), Q(1)), repeat=5):
            F = (1-q)*sum(q**d*(1-z) for d,z in enumerate(p)) + q**5
            for r in range(6):
                err = [z - int(d<r) for d,z in enumerate(p)]
                shifted = sum(q**(d-r)*u for d,u in enumerate(err))
                require(sum(err)==sum(p)-r,'critical excess')
                require(F==q**r*(1-(1-q)*shifted),'signed sum')
                n += 1
    return n

def phase():
    n=0
    for k in range(1,10):
        for s in (Q(1,2), Q(7,8), Q(29,30)):
            q=s**k
            # P(i/k <= U < (i+1)/k) for density b exp(-bu)/(1-q)
            w=[s**i*(1-s)/(1-q) for i in range(k)]
            require(sum(w)==1,'phase normalization')
            for j in range(-3*k,6*k+1):
                # Each open cell has constant ceiling. Endpoints have zero mass.
                v=sum(m*q**max(0,ceil(Q(2*j-2*i-1,2*k))) for i,m in enumerate(w))
                require(v==s**max(0,j),'clipped ceiling')
                n+=1
            for shift in range(k):
                for i in range(k):
                    # Rotation identity per individual cell
                    target=(i+shift)%k
                    require(w[target]==w[i]*s**shift*q**(-((i+shift)//k)),'rotation')
    # Replacing U by a uniform variable gives a false interpolation even for a single layer.
    wrong=(1+Q(1,4))/2
    require(wrong != Q(1,2),'negative control')
    return {'clipped_ceilings':n,'wrong_uniform':str(wrong),'correct_tilted':'1/2'}

def algebra():
    # occupancy escape h(z+1) - q h(z), monotone posterior likelihood, and 7/8
    n=0
    for q in (Q(1,4),Q(1,2),Q(3,4),Q(25,26)):
        h=lambda z:1-q**z
        for z in range(1,31):
            require((h(z+1)-q*h(z))/h(z)>=Q(1,z),'escape')
            for k in range(1,33):
                require(h(z+k)/ (k+1)<=h(z+k-1)/k,'decreasing ratio')
                n += 1
    for i in range(6,31):
        cost=lambda j:Q(4*(j+1),2**(j-1))
        require(cost(i)-cost(i+1)==Q(2*i,2**(i-1)),'tail telescope')
    require(cost(6)==Q(7,8),'7/8')
    # a=ln 2. Series in b=a theta for a delta=b/(1-exp(-b))-1
    # product of the truncated proposed series with (1-exp(-b))/b
    coeff=[Q(1),Q(1,2),Q(1,12),Q(0)]
    require(all(sum(coeff[i]*Q((-1)**(j-i),factorial(j-i+1)) for i in range(j+1))
                == int(j==0) for j in range(4)), 'Taylor coefficients')
    return n

if __name__=='__main__':
    print(json.dumps({'stopped':stopped(),'thresholds':sum_threshold(),
                      'phase':phase(),'one_step':algebra(),'status':'PASS'},ensure_ascii=False))
