#!/usr/bin/env python3
"""Independent crosscheck of the numeric constants of the no-smoothing note.

Recomputes, with mpmath at 60 digits (findroot for the critical points, plain float
evaluation for the drift search), the constants certified with arb balls by
the round 5 checks script (option --out). Prints text, each value rounded to the digits the note states.
Usage: python3 -I <this file>
"""
import math
from mpmath import mp, mpf, tanh, sech, findroot, pi, sqrt, log, polylog

mp.dps = 60
h = lambda u: tanh(u) + u * sech(u) ** 2            # g'(x), u = x/delta

uc = findroot(lambda u: 1 - u * tanh(u), mpf("1.2"))      # h'(u) = 0
c1 = h(uc)
us = findroot(lambda u: 1 - h(u), mpf("0.64"))            # d/du [u (1 - tanh u)] = 0
minf = us * (1 - tanh(us))
d1 = sqrt(2 / pi)
m0 = polylog(2, mp.expj(pi / 3)).imag / 2                 # Cl_2(pi/3)/2
m0_int = mp.quad(lambda v: -log(2 * mp.sin(v)), [0, pi / 6])   # same integral, direct quadrature

def drift(t):
    D, hh = float(d1), float(pi * d1 / 2)
    best = 1e99
    for i in range(1, 400):
        Tp = t + 0.005 + (hh - t - 0.006) * i / 400
        for j in range(1, 400):
            ep = (hh - Tp - 1e-7) * j / 400
            c = 0.0 if Tp + ep <= hh / 2 else D
            G = 2 * (Tp + ep) ** 2 + 4 * c * Tp + (2 / math.e) * math.log((Tp + ep) / ep)
            best = min(best, float(minf * d1) + (G + math.log(2)) / (4 * (Tp - t)))
    return best

print("sup|g'|          = %.4f (<= 3/2: %s)" % (c1, c1 <= mpf("1.5")))
print("critical u       = %.4f" % uc)
print("m_inf / delta    = %.5f" % minf)
print("delta_1          = %.5f" % d1)
print("pi delta_1 / 2   = %.5f (sqrt(pi/2) = %.5f)" % (pi * d1 / 2, sqrt(pi / 2)))
print("pi delta_1 / 4   = %.5f" % (pi * d1 / 4))
print("m_inf at delta_1 = %.4f" % (minf * d1))
print("m_0              = %.5f (quadrature %.5f)" % (m0, m0_int))
print("drift on [0,0.5] = %.2f" % drift(0.5))
print("drift on [0,1]   = %.1f" % drift(1.0))
