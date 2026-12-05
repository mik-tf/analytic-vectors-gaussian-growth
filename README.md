# Analytic vectors and Gaussian growth for g(Q)+g(P)

Author: Michaël Perreault

Version 1.0.3, 2026-12-05.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24699270.svg)](https://doi.org/10.5281/zenodo.24699270)

Let [Q,P] = i, let ψ0 be the vacuum of one mode, and let A = g(Q) + g(P) with g(x) = x tanh(x/δ). We prove three things. First, ψ0 is an analytic vector of A for every δ > 0. Second, ψ0 lies in the domain of exp(TA) for every T < πδ/2, with an explicit bound whose leading term is 2T²; the spectral tail of A in the vacuum is therefore at most exponential at rate πδ. Third, the Gaussian bound ‖exp(tA)ψ0‖² ≤ exp(α + βt²) is equivalent to linear drift of the mean of |Q| in the tilted states, to a bound on a tilted-variance integral, and to finiteness of the moment radius R of the vacuum measure. We add, at the widths δn = sqrt(2n/π) with n ≤ 11, the model operator B = P + g(Q), whose Gaussian rate is sharp there, and a proof that the natural split of the problem into positive and negative frequencies fails there. One question stays open: the drift bound beyond t = πδ1/2 at the candidate width δ1 = sqrt(2/π). Version 1.0.2 corrects one statement of version 1.0.1 and one bound in a proof; see the Version history.

Source: [paper.md](paper.md). Text: CC BY 4.0 ([LICENSE-paper.md](LICENSE-paper.md)). Code in `lean/` and `code/`: MIT ([LICENSE](LICENSE)).

Archive contents: `paper.md` and the PDF; `lean/` (the Lean 4 formalisation of the scalar steps and the axiom check); `code/` (the scripts that certify the numerical constants); `evidence/` (the outputs of the scripts, and the files and logs of the Lean comparator check); `PROVENANCE.md`.

## Re-run

See the Code and data section of the paper for the scripts and the archived outputs.

## Cite as

Perreault, M. Analytic vectors and Gaussian growth for g(Q)+g(P). https://doi.org/10.5281/zenodo.24699270 (concept DOI, all versions). See [CITATION.cff](CITATION.cff).
