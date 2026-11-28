"""Recompute the exact finite data in the paper. Requires Python 3.8 or later."""

import argparse
import hashlib
import json
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import prod
from pathlib import Path
from zipfile import ZipFile


PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31)
LOW = (3, 5, 7)
HIGH = tuple(p for p in PRIMES if p > 7)
CONTENTS = (51, 55)
SLOPES = (2, 4)
INDICES = (0, 1)


def valuation(value, prime):
    if value == 0:
        raise ValueError("The valuation of zero is not a finite exponent.")
    exponent = 0
    while value % prime == 0:
        exponent += 1
        value //= prime
    return exponent


def state(t):
    values = [CONTENTS[i] * (SLOPES[i] * t + 1) for i in INDICES]
    return tuple(tuple(valuation(value, p) for value in values) for p in PRIMES)


def accepted(entries):
    by_prime = dict(zip(PRIMES, entries))
    if any(left and right for left, right in entries):
        return False
    if any(max(by_prime[p]) > 1 for p in LOW):
        return False
    if by_prime[17][0] != 1 or by_prime[11][1] != 1:
        return False
    counts_low = [sum(by_prime[p][i] > 0 for p in LOW) for i in INDICES]
    counts_high = [sum(by_prime[p][i] > 0 for p in HIGH) for i in INDICES]
    return (min(counts_low) >= 1 and prod(counts_low) <= 2
            and min(counts_high) >= 1 and prod(counts_high) <= 3)


def phase(entries, endpoint):
    degree = 0
    for p, entry in zip(PRIMES, entries):
        if p <= endpoint:
            degree += sum(entry)
        else:
            degree += sum(valuation(content, p) for content in CONTENTS)
    return (-1) ** degree


def gate_interval(first, last):
    rows = [state(t) for t in range(first, last + 1)]
    size = len(rows)
    good = [(t, row) for t, row in enumerate(rows, first) if accepted(row)]
    endpoints = (13, 19, 31)
    means = {str(y): str(Fraction(sum(phase(row, y) for _, row in good), size))
             for y in endpoints}
    cut = sum(p <= 13 for p in PRIMES)
    lower = Counter(row[:cut] for row in rows)
    upper = Counter(row[cut:] for row in rows)
    mixed_numerator = 0
    for left, left_count in lower.items():
        for right, right_count in upper.items():
            joined = left + right
            if accepted(joined):
                mixed_numerator += left_count * right_count * phase(joined, 31)
    mixed = Fraction(mixed_numerator, size * size)
    result = dict(interval=[first, last], size=size, accepted=len(good),
                  partial_means=means, mixed=str(mixed),
                  remainder=str(Fraction(means["31"]) - mixed))
    if size == 61:
        result["accepted_samples"] = []
        for t, row in good:
            upper_hits = []
            for p, exponents in zip(PRIMES, row):
                if p > 13:
                    primitive = [exponents[i] - valuation(CONTENTS[i], p) for i in INDICES]
                    if any(primitive):
                        upper_hits.append([p, primitive])
            result["accepted_samples"].append(dict(t=t, local_sign=phase(row, 13),
                                                   full_sign=phase(row, 31),
                                                   upper_primitive_exponents=upper_hits))
    return result


def exact_distance(forms, first, size, primes):
    """Model atoms off the empirical support enter through the overlap formula."""
    samples = Counter(tuple(tuple(valuation(a*t + b, p) for a, b in forms)
                            for p in primes) for t in range(first, first + size))

    @lru_cache(maxsize=None)
    def local_atom(p, exponents):
        period = p ** (max(exponents) + 1)
        hits = 0
        for residue in range(period):
            matches = all((a*residue + b) % p**v == 0 and
                          (a*residue + b) % p**(v + 1) != 0
                          for (a, b), v in zip(forms, exponents))
            hits += matches
        return Fraction(hits, period)

    overlap = Fraction()
    for observation, count in samples.items():
        model_mass = prod(local_atom(p, x) for p, x in zip(primes, observation))
        overlap += min(Fraction(count, size), model_mass)
    return dict(forms=[list(pair) for pair in forms], interval=[first, first + size - 1],
                primes=list(primes), observed_atoms=len(samples), total_variation=str(1 - overlap))


def product_distances(forms, first, size, primes):
    """Forget the labels by multiplying the forms, then optionally forget powers."""
    def value(t):
        return prod(a*t + b for a, b in forms)

    full = Counter(tuple(valuation(value(t), p) for p in primes)
                   for t in range(first, first + size))
    binary = Counter()
    for row, count in full.items():
        binary[tuple(int(v > 0) for v in row)] += count

    @lru_cache(maxsize=None)
    def scalar_atom(p, exponent):
        modulus = p**(exponent + 1)
        count = sum(value(r) % p**exponent == 0 and value(r) % modulus != 0
                    for r in range(modulus))
        return Fraction(count, modulus)

    hit = {p: Fraction(sum(value(r) % p == 0 for r in range(p)), p) for p in primes}
    overlap_full = sum(min(Fraction(count, size), prod(scalar_atom(p, v)
                           for p, v in zip(primes, row))) for row, count in full.items())
    overlap_binary = sum(min(Fraction(count, size), prod(hit[p] if v else 1 - hit[p]
                             for p, v in zip(primes, row))) for row, count in binary.items())
    return dict(product_valuation_tv=str(1 - overlap_full),
                product_divisibility_tv=str(1 - overlap_binary))


def boundary_check():
    """Count actual hits on the boundary both pointwise and by CRT root labels."""
    sample = []
    for t in range(29, 450):
        entries = dict(zip(PRIMES, state(t)))
        counts = [sum((entries[p][i] if p <= 13 else valuation(CONTENTS[i], p)) > 0
                      for p in HIGH) for i in INDICES]
        before = (min(counts) >= 1, prod(counts) <= 3)
        after = (min(counts) + 1 >= 1, prod(n + 1 for n in counts) <= 3)
        if before != after:
            sample.append(t)
    results = []
    for band in ((17, 19, 23), (29, 31)):
        def hit(t, p):
            return any((slope * t + 1) % p == 0 for slope in SLOPES)

        counts = [sum(hit(t, p) for p in band) for t in sample]
        roots = {p: {r for r in range(p) if hit(r, p)} for p in band}
        singles = sum(sum(t % p in roots[p] for t in sample) for p in band)
        pairs = sum(sum(t % p in roots[p] and t % q in roots[q] for t in sample)
                    for p, q in combinations(band, 2))
        if (sum(counts), sum(n*n for n in counts)) != (singles, singles + 2*pairs):
            raise ArithmeticError("The pointwise and congruence counts disagree.")
        results.append(dict(primes=list(band), boundary_size=len(sample),
                            first_moment_sum=singles, second_moment_sum=singles + 2*pairs))
    return results


def results():
    forms = ((1, 0), (1, 2), (3, 1))
    primes = PRIMES[:5]
    joint = exact_distance(forms, 1, 120, primes)
    collapsed = product_distances(forms, 1, 120, primes)
    if not (Fraction(collapsed["product_divisibility_tv"]) <=
            Fraction(collapsed["product_valuation_tv"]) <= Fraction(joint["total_variation"])):
        raise ArithmeticError("Projection increased total variation.")
    return dict(format_version=1, gate_example=dict(contents=list(CONTENTS),
                slopes=list(SLOPES), intercepts=[1, 1], prime_bound=31, split=13,
                intervals=[gate_interval(29, 449), gate_interval(738, 798)]),
                boundary_check=boundary_check(),
                full_valuation_example=joint, product_projections=collapsed,
                first_form_only_tv=exact_distance((forms[0],), 1, 120, primes)["total_variation"])


def verify_archive(path):
    manifest = json.loads(Path(__file__).with_name("sources.json").read_text(encoding="utf-8"))
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024*1024), b""):
            digest.update(block)
    match = next((row for row in manifest["archives"] if row["sha256"] == digest.hexdigest()), None)
    if match is None:
        raise SystemExit("Archive digest does not match a source in sources.json.")
    with ZipFile(path) as archive:
        for item in match["members"]:
            if hashlib.sha256(archive.read(item["member"])).hexdigest() != item["sha256"]:
                raise SystemExit("Source member digest mismatch: " + item["member"])
    return len(match["members"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", action="store_true", help="print recalculated JSON")
    parser.add_argument("--certificate", type=Path,
                        default=Path(__file__).with_name("certificate.json"))
    parser.add_argument("--archive", type=Path, help="also check a source archive against sources.json")
    args = parser.parse_args()
    observed = results()
    if args.emit:
        print(json.dumps(observed, indent=2))
        return
    expected = json.loads(args.certificate.read_text(encoding="utf-8"))
    if observed != expected:
        raise SystemExit("Certificate mismatch.")
    print("Verified both signed intervals, all recorded sign changes, the boundary moments,"
          " and the full and projected total variation distances.")
    if args.archive is not None:
        print("Verified", verify_archive(args.archive), "source members and the supplied archive.")


if __name__ == "__main__":
    main()
