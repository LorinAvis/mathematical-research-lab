"""Directed rational checks for two separately credited, post-freeze review corollaries."""
from fractions import Fraction as Q
import json
from verify7900 import exp_bounds, ln_two, pow_two, upward, certify
from budget8400 import compute

def checked():
    # This also re-establishes the certified brackets for alpha, beta, gamma.
    certify()
    row=compute()
    assert row['per_depth']=={'main_physical':244,'main_log':72,'fast_physical':229,'fast_log':51}
    main=row['aggregate']['main']
    assert main<Q('5707.186474')
    bh=Q('.5')-Q('.43939')
    bl=Q('.5')-Q('.43940')
    coefficient=244*pow_two(9*bl)[0]/(pow_two(bh)[1]-1)
    assert coefficient>8000
    split=25
    assert Q(2)**(8-split)<(Q(72,244))**2
    c=Q('.042')
    assert bl*ln_two()[0]>c
    # sup (229 L-9919)_+ exp(-c L) at L=9919/229+1/c
    stationary=Q(9919,229)+1/c
    fast=229/c*exp_bounds(-c*stationary)[1]
    gamma=Q('.80986')
    hi=Q('.43940')
    far=274*(1+1/(1-pow_two(-gamma)[1]))*pow_two(-split*(gamma/(1+gamma)-hi))[1]
    cutoff=(274*(2**9-1)+Q('7.5'))*pow_two(-split*(1-hi))[1]
    old=3675*pow_two(split*(hi-Q('.40493')))[1]
    assert fast<326 and far<793 and cutoff<9 and old<6679
    assert main+fast+far+cutoff<6836<6850
    # For the energy renewal measure, a^2 < 2(1-a) bounds its nonpositive mass by 2/mu.
    _,a_hi=ln_two()
    mu_lo=1-a_hi
    energy=2/mu_lo
    assert a_hi*a_hi<2*mu_lo and energy<Q('6.518')
    return dict(window=dict(virtual_row_coefficient_lower=8000,main=upward(main),
        remaining_fast=upward(fast),far=upward(far),initial=upward(cutoff),
        small_thresholds=upward(main+fast+far+cutoff),large_thresholds=upward(old),constant=6850),
        energy=dict(error_coefficient='2/(1-log(2))',upper=upward(energy)))

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions.')
    print(json.dumps(checked(),indent=2))
