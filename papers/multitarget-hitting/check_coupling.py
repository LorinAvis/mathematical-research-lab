"""Exact finite-window checks for the two CDF bounds used in the coupling."""

from itertools import accumulate, product
from math import factorial, prod


def allocations(total, blocks):
    if blocks == 1:
        yield (total,)
        return
    for count in range(total + 1):
        for rest in allocations(total - count, blocks - 1):
            yield (count, *rest)


def rows_by_total(lengths, limit):
    rows = []
    for total in range(limit + 1):
        weighted = []
        for counts in allocations(total, len(lengths)):
            weight = factorial(total) // prod(factorial(v) for v in counts)
            weight *= prod(t**v for t, v in zip(lengths, counts))
            weighted.append((tuple(accumulate(counts)), weight))
        rows.append(weighted)
    return rows


def unnormalised_cdf(total, rows, bounds):
    weights = [0] * (total + 1)
    for prefix, weight in rows:
        if all(v >= b for v, b in zip(prefix, bounds)):
            weights[prefix[-2]] += weight
    return list(accumulate(weights))


def check():
    schedules = [(1, 1), (3, 1, 2), (1, 2, 3, 1), (3, 1, 1, 2)]
    total_limit = 9
    constraint_sets = pairs = inequalities = 0
    for lengths in schedules:
        rows = rows_by_total(lengths, total_limit)
        for bounds in product(range(4), repeat=len(lengths)):
            constraint_sets += 1
            cdfs = [unnormalised_cdf(n, row, bounds) for n, row in enumerate(rows)]
            for cdf, next_cdf in zip(cdfs, cdfs[1:]):
                denom, next_denom = cdf[-1], next_cdf[-1]
                if not denom or not next_denom:
                    continue
                pairs += 1
                for k, value in enumerate(next_cdf):
                    lower = cdf[k - 1] if k else 0
                    upper = cdf[min(k, len(cdf) - 1)]
                    if not lower * next_denom <= value * denom <= upper * next_denom:
                        raise AssertionError((lengths, bounds, len(cdf) - 1, k))
                    inequalities += 2
    print(f'constraint_sets={constraint_sets}; adjacent_total_pairs={pairs}; '
          f'cdf_inequalities={inequalities}; failures=0')


if __name__ == '__main__':
    check()
