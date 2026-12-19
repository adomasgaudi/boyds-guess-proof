"""Seeded numerical diagnostics for the shared-Schur-jet proximity bound."""

import cmath
import math
import random


def phi(center, z):
    return (center + z) / (1 + center.conjugate() * z)


def distance(z, w):
    return abs(phi(-w, z))


def inverse_steps(parameters, z, tail):
    for parameter in reversed(parameters):
        tail = phi(parameter, z * tail)
    return tail


def disk_sample(rng, maximum=1):
    return cmath.rect(maximum * math.sqrt(rng.random()), math.tau * rng.random())


def main():
    rng = random.Random(421807)
    largest_pair = largest_zero = largest_disc = zero_residual = 0.0
    pair_count = zero_count = 0
    for _ in range(12000):
        m = rng.randint(1, 12)
        b = cmath.rect(rng.uniform(0.65, 0.99), math.tau * rng.random())
        # A small real first parameter leaves room for forcing a zero.
        parameters = [rng.uniform(0.001, 0.18)]
        parameters.extend(disk_sample(rng, 0.23) for _ in range(m - 1))
        radius = abs(b)**m
        cap = 2 * radius / (1 + radius**2)
        # Rotated Blaschke factors give random remainders. Sometimes use
        # unimodular constants, so the resulting product has degree exactly m.
        tails = [cmath.rect(1, math.tau * rng.random()) *
                 (phi(-disk_sample(rng, 0.9), b) if rng.random() < 0.7 else 1)
                 for _ in range(2)]
        a = inverse_steps(parameters, b, tails[0])
        h = inverse_steps(parameters, b, tails[1])
        largest_pair = max(largest_pair, distance(a, h) / cap)
        pair_count += 1
        target = 0j
        for parameter in parameters:
            target = phi(-parameter, target) / b
            if abs(target) >= 1:
                break
        else:
            # The remainder z -> phi(target,phi(-b,z)) is a degree-one
            # Blaschke product with the prescribed value at b.
            a = inverse_steps(parameters, b, phi(target, phi(-b, b)))
            zero_residual = max(zero_residual, abs(a))
            largest_zero = max(largest_zero, abs(h) / cap)
            zero_count += 1
        center = disk_sample(rng, 0.995)
        t = rng.uniform(0.001, 0.999)
        rotation = cmath.rect(1, cmath.phase(center))
        ends = [b * phi(center, sign * t * rotation) for sign in (-1, 1)]
        scaled = distance(*ends)
        largest_disc = max(largest_disc, scaled / (2 * abs(b) * t / (1 + abs(b)**2 * t**2)))
        points = [b * phi(center, disk_sample(rng, t)) for _ in range(2)]
        assert distance(*points) <= scaled + 2e-13

    # The boundary tails can give equality. Given r and m, the common
    # parameters are r**m followed by zeros and b is the positive real r.
    for m in (1, 2, 6, 12):
        r = 0.91
        parameters = [r**m] + [0.0] * (m - 1)
        a = inverse_steps(parameters, r, -1.0)
        h = inverse_steps(parameters, r, 1.0)
        assert abs(a) < 1e-14
        assert abs(h - 2 * r**m / (1 + r**(2*m))) < 1e-14
    assert max(largest_pair, largest_zero, largest_disc) <= 1 + 1e-12
    assert zero_count >= 5000 and zero_residual < 1e-13
    print(f"{pair_count} random shared-jet pairs, max distance / cap = {largest_pair:.12g}")
    print(f"{zero_count} forced-zero pairs, max |H(b)| / cap = {largest_zero:.12g}")
    print(f"Max forced-zero residual = {zero_residual:.3g}")
    print(f"{pair_count} randomly rotated discs, max image diameter / cap = {largest_disc:.12g}")
    print("Four boundary-remainder examples reach the cap.")


if __name__ == "__main__":
    main()
