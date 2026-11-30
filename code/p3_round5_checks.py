"""Round 5 checks (no-smoothing, x tanh(x/delta) at delta_1 = sqrt(2/pi)). Cheap, one thread.

 1. Lemma 24: Re g(x - ir) - |x| <= delta * 2u/(e^{2u} - 1), u = |x|/delta, for |r| < pi delta/2,
    and Re g(x - ir) <= |x| for |r| <= pi delta/4.
 2. Lemma 25 (Fourier identities) on the F-invariant even real phi = h_0 + 0.7 h_4:
    E(r, s) = E(s, r) and the g(P) term 2 Re int cosh(2sx) conj(phi_r) (g(P)phi)_r = D(s, r).
 3. Theorem 26 start value: int cosh(2Rx) |psi0(x - iR)|^2 dx = e^{2R^2}.
 4. Theorem 26 / Corollary 28 constants at delta_1: Gamma(T) and the drift constant.
Usage: nice -n 19 python3 p3_round5_checks.py [--out FILE.json]
With --out, also runs the rigorous constants block (python-flint arb balls, section
"rigorous" below) and writes it as JSON: every numeric constant the note's proofs use
(sup|g'|, m_inf, m_0, delta_1, pi delta_1/2, the drift bounds 3.79 and 11.81).
Run it with the python-flint venv; default behaviour (no --out) is unchanged.
"""
import argparse
import json
import sys
import numpy as np

_ap = argparse.ArgumentParser()
_ap.add_argument("--out", default=None, help="write the rigorous constants as JSON to this path")
_args = _ap.parse_args()

d = float(np.sqrt(2 / np.pi))
g = lambda z: z * np.tanh(z / d)

# check 1
worst1, worst2 = -1e9, -1e9
xs = np.concatenate([np.linspace(1e-6, 0.2, 4001), np.linspace(0.2, 30, 20001)])
for r in np.linspace(1e-4, np.pi * d / 2 - 1e-4, 2000):
    v = np.real(g(xs - 1j * r)) - xs
    u = xs / d
    worst1 = max(worst1, np.max(v - d * 2 * u / np.expm1(2 * u)))
    if r <= np.pi * d / 4:
        worst2 = max(worst2, np.max(v))
print(f"check 1: max [Re g - |x| - delta 2u/(e^2u - 1)] = {worst1:.3e} (<= 0); "
      f"max [Re g - |x|] on |r| <= pi delta/4 = {worst2:.3e} (<= 0)")

# check 2
x = np.linspace(-14, 14, 5601)
dx = x[1] - x[0]
def phi(z):
    h0 = np.pi ** -0.25 * np.exp(-z * z / 2)
    H4 = 16 * z ** 4 - 48 * z ** 2 + 12
    return h0 * (1 + 0.7 * H4 / np.sqrt(2 ** 4 * 24))
Fphi = np.array([np.sum(phi(x) * np.exp(-1j * x * k)) * dx for k in x[::40]]) / np.sqrt(2 * np.pi)
print(f"check 2: max |F phi - phi| on grid = {np.max(np.abs(Fphi - phi(x[::40]))):.2e}")
def E(r, s):
    return np.sum(np.cosh(2 * s * x) * np.abs(phi(x - 1j * r)) ** 2) * dx
def D(r, s):
    return 2 * np.sum(np.cosh(2 * s * x) * np.real(g(x - 1j * r)) * np.abs(phi(x - 1j * r)) ** 2) * dx
xi = x
gP_weights = g(xi) * phi(xi) * dx / np.sqrt(2 * np.pi)
def gP_line(r):  # (g(P) phi)(x - ir) = (2 pi)^{-1/2} int g(xi) phi(xi) e^{i (x - ir) xi} dxi
    return np.exp(1j * np.outer(x, xi) + r * xi[None, :]) @ gP_weights
wE, wD = 0.0, 0.0
for (r, s) in [(0.3, 0.9), (1.0, 0.2), (0.7, 1.2), (1.2, 1.1)]:
    wE = max(wE, abs(E(r, s) / E(s, r) - 1))
    lhs = 2 * np.sum(np.cosh(2 * s * x) * np.real(np.conj(phi(x - 1j * r)) * gP_line(r))) * dx
    wD = max(wD, abs(lhs / D(s, r) - 1))
print(f"check 2: max |E(r,s)/E(s,r) - 1| = {wE:.2e}; max |gP-term/D(s,r) - 1| = {wD:.2e}")

# check 3
xq = np.linspace(-40, 40, 400001)
err = 0.0
for R in [0.3, 0.8, 1.25]:
    v = np.sum(np.cosh(2 * R * xq) * np.pi ** -0.5 * np.exp(-xq ** 2 + R * R)) * (xq[1] - xq[0])
    err = max(err, abs(v / np.exp(2 * R * R) - 1))
print(f"check 3: max rel error of int cosh(2Rx)|psi0(x-iR)|^2 vs e^(2R^2) = {err:.2e}")

# check 4
h = np.pi * d / 2
def Gam(T):
    e = np.linspace(1e-6, h - T - 1e-9, 200001)
    c = np.where(T + e <= np.pi * d / 4, 0.0, d)
    v = 2 * (T + e) ** 2 + 4 * c * T + (2 / np.e) * np.log((T + e) / e)
    i = int(np.argmin(v))
    return v[i], e[i]
print(f"check 4: pi delta_1/2 = {h:.5f}, pi delta_1/4 = {h/2:.5f}, m_inf = {0.278465*d:.4f}")
for T in [0.1, 0.5, 1.0, 1.2, 1.25]:
    G, e = Gam(T)
    print(f"         Gamma({T}) = {G:.3f} (eps = {e:.4f})")
for t in [0.5, 1.0]:
    best = min(((Gam(Tp)[0] + np.log(2)) / (Tp - t), Tp) for Tp in np.linspace(t + 0.01, h - 1e-4, 300))
    print(f"         drift on [0, {t}]: f_L' <= {best[0]:.2f} (T' = {best[1]:.3f}), <|Q|> <= {0.278465*d + best[0]/4:.2f}")


# ---------------------------------------------------------------------------
# rigorous constants (arb balls); only with --out
# ---------------------------------------------------------------------------
def rigorous():
    from flint import arb, acb, ctx
    ctx.prec = 300
    pi = arb.pi()
    one = arb(1)

    def iv(x):
        return {"lo": x.lower().str(25, radius=False), "hi": x.upper().str(25, radius=False)}

    def hfun(u):      # g'(x) = h(u), u = x/delta, independent of delta
        return u.tanh() + u / (u.cosh() ** 2)
    def crit(u):      # h'(u) = 2 sech^2(u) (1 - u tanh u); sign of 1 - u tanh u
        return one - u * u.tanh()

    def bisect(f, lo, hi, falling):
        lo, hi = arb(lo), arb(hi)
        a, b = (f(lo) > 0, f(hi) < 0) if falling else (f(lo) < 0, f(hi) > 0)
        assert a and b, "no certified sign change"
        for _ in range(80):
            m = (lo + hi) / 2
            if (f(m) > 0) == falling:
                lo = m
            else:
                hi = m
        return lo, hi

    def ball(lo, hi):
        return arb((lo + hi) / 2, (hi - lo) / 2)

    out = {"precision_bits": 300}
    # sup |g'|: 1 - u tanh u is strictly decreasing on u > 0 (derivative -tanh u - u sech^2 u < 0),
    # so h' changes sign exactly once, at u_c; h is odd, h >= 0 on u >= 0, h(u) -> 1.
    lo, hi = bisect(crit, "1", "1.5", True)
    uc = ball(lo, hi)
    c1 = hfun(uc)
    out["sup_abs_gprime"] = {"critical_point_u": iv(uc), "value": iv(c1),
                             "stated": "1.1997", "le_3_over_2": bool(c1 < arb("1.5")),
                             "two_c1_le_3": bool(2 * c1 < 3)}
    # m_inf / delta = sup_u u (1 - tanh u); derivative 1 - h(u); h increasing on [0, u_c],
    # h(u_c) > 1 and h decreases to 1 on [u_c, inf) so h > 1 there: unique root in (0, u_c).
    assert hfun(arb(lo)) > 1
    lo2, hi2 = bisect(lambda u: one - hfun(u), "0.5", "0.7", True)
    us = ball(lo2, hi2)
    m_inf = us * (one - us.tanh())
    d1 = (2 / pi).sqrt()
    out["m_inf_over_delta"] = {"argmax_u": iv(us), "value": iv(m_inf), "stated": "0.27846"}
    out["delta_1"] = {"value": iv(d1), "stated": "0.79788"}
    out["pi_delta_1_over_2"] = {"value": iv(pi * d1 / 2), "equals_sqrt_pi_over_2": bool((pi * d1 / 2 - (pi / 2).sqrt()).contains(0)),
                                "stated": "1.25331"}
    out["pi_delta_1_over_4"] = {"value": iv(pi * d1 / 4)}
    out["m_inf_at_delta_1"] = {"value": iv(m_inf * d1), "stated": "0.2222", "le_stated": bool(m_inf * d1 < arb("0.2222"))}
    # m_0 = int_{pi/3}^{pi/2} (-ln cos u - ln 2) du = int_0^{pi/6} -ln(2 sin v) dv = Cl_2(pi/3)/2,
    # Cl_2(t) = Im Li_2(e^{it}).
    z = acb(0, pi / 3).exp()
    cl2 = z.polylog(2).imag if hasattr(z, "polylog") else None
    if cl2 is None:
        from flint import acb as _a
        cl2 = _a.polylog(z, 2).imag
    out["m_0"] = {"value": iv(cl2 / 2), "stated": "0.50747"}
    # drift bounds at delta_1: any admissible (T', eps) gives an upper bound; locate by numpy,
    # certify the chosen point with balls.
    h = pi * d1 / 2
    hf = float(h.mid())
    d1f = float(d1.mid())
    def Gam_ball(Tp, ep):
        c = arb(0) if (Tp + ep) <= pi * d1 / 4 else d1
        return 2 * (Tp + ep) ** 2 + 4 * c * Tp + (2 / arb(1).exp()) * ((Tp + ep) / ep).log()
    def drift(t, Tp, ep):
        assert Tp + ep < h and Tp > t
        return m_inf * d1 + (Gam_ball(Tp, ep) + arb(2).log()) / (4 * (Tp - t))
    res = {}
    for t, stated in ((0.5, "3.79"), (1.0, "11.81")):
        best = None
        for Tp in np.linspace(t + 0.01, hf - 1e-3, 120):
            Tp = float(Tp)
            for ep in np.linspace(1e-4, hf - Tp - 1e-6, 400):
                ep = float(ep)
                c = 0.0 if Tp + ep <= hf / 2 else d1f
                v = 2 * (Tp + ep) ** 2 + 4 * c * Tp + (2 / np.e) * np.log((Tp + ep) / ep)
                v = (v + np.log(2)) / (4 * (Tp - t))
                if best is None or v < best[0]:
                    best = (v, Tp, ep)
        # nudge to dyadic rationals so the point is exact
        Tp, ep = arb(round(best[1], 6)), arb(round(best[2], 6))
        val = drift(arb(t), Tp, ep)
        res["on_0_to_%s" % t] = {"T_prime": str(round(best[1], 6)), "eps": str(round(best[2], 6)),
                                 "upper_bound": iv(val), "stated": stated,
                                 "le_stated_rounded_up": bool(val < arb(stated))}
    out["drift_bound_upper"] = res
    return out

if _args.out:
    try:
        R = rigorous()
    except ImportError as exc:
        sys.exit("--out needs python-flint: %s" % exc)
    with open(_args.out, "w") as fh:
        json.dump(R, fh, indent=1, sort_keys=True)
        fh.write("\n")
    print("wrote", _args.out)
