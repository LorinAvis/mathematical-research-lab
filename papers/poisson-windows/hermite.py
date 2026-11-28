from fractions import Fraction as F
from math import comb


def pair_product(a,b):
    endpoints=[x*y for x in a for y in b]
    return min(endpoints),max(endpoints)


def polynomial_upper(theta,exp1):
    # The fixed Hermite nodes 0,1,3 avoid approximating any nonintegral powers.
    matrix=[[1,0,0,0,0],[1,1,1,1,1],[0,1,2,3,4],[1,3,9,27,81],[0,1,6,27,108]]
    aug=[[F(v) for v in row]+[F(j==i) for j in range(5)] for i,row in enumerate(matrix)]
    for col in range(5):
        pivot=next(row for row in range(col,5) if aug[row][col])
        aug[col],aug[pivot]=aug[pivot],aug[col]
        denom=aug[col][col]
        aug[col]=[v/denom for v in aug[col]]
        for row in range(5):
            if row!=col:
                scale=aug[row][col]
                aug[row]=[u-scale*v for u,v in zip(aug[row],aug[col])]
    t0,t1=theta
    e0,e1=exp1
    values=[(F(1),F(1)), exp1,(t0*e0/2,t1*e1/2),(e0*e0,e1*e1),
            (t0*e0*e0/4,t1*e1*e1/4)]
    coefficients=[]
    for row in aug:
        products=[pair_product((k,k),span) for k,span in zip(row[5:],values)]
        coefficients.append(tuple(map(sum,zip(*products))))
    def moments(t):
        result=[F(1)]
        for n in range(1,5):
            result.append(sum(comb(n-1,j-1)*t/j*result[n-j] for j in range(1,n+1)))
        return result
    spans=zip(moments(t0),moments(t1))
    return tuple(map(sum,zip(*(pair_product(c,m) for c,m in zip(coefficients,spans)))))
