# Provenance

Paper: "Analytic vectors and Gaussian growth for g(Q)+g(P)", version 1.0.3, author Michaël Perreault. Dates are local time (UTC-5). Commit hashes are those of the working repository, which is private and not part of this archive.

## Timeline

| Date | Step | Commit |
|---|---|---|
| 2026-11-28 | The question: can a smoothed length have a Gaussian vacuum tail? Posed as the open question of the author's earlier work, A one-mode quantization of the clock bound on a null cone, and its sensitivity to operator ordering (doi:10.5281/zenodo.24575468), Section 7 there; first note with obstructions and a conjecture | dd0e8e8 |
| 2026-11-28 | Proof round 1 and round 2 (Lemma W), independent check of round 2 | 164ab09, 5975bcb, fde3a8e |
| 2026-11-29 | Proof round 3 (Gaussian growth bound) and its independent check | b0bf470, ea90c6a |
| 2026-11-29 | Proof round 4 and its independent check, then check fixes | a1a3a65, 916d100, 5bf7ed9 |
| 2026-11-29 | Proof round 5 (strip bound, T* at least pi delta/2), its independent check, check fixes | 9765ef3, 20e8e27, 1420586 |
| 2026-11-29 | Note draft 0.1 (unconditional results only) | 78a3bd1 |
| 2026-11-29 | Dated prior-art search record (arXiv, WebSearch tool, GitHub, Mathlib) | cb6d8f3 |
| 2026-11-29 | Prior-work section, lint, preview PDF | 5cc4e04 |
| 2026-11-29 | Lean formalisation, scope (b), partial | da583a2 |
| 2026-11-29 | Independent review round 1 (math), fixes and Lemma 0 | ac6640f, f73acb9, 6373cb2 |
| 2026-11-29 | Independent review round 2 and fixes | a67bf6a, 560e3b8 |
| 2026-11-29 | Lean Zulip archive search, citation changes | 1d33bf5 |
| 2026-11-29 | Independent review round 3 (four minor findings) | d2c442f |
| 2026-11-30 | Review round 3 fixes, Lean table, this file, PDF rebuilt | the commit that adds this file |
| 2026-11-30 | Independent review round 4 (diff d2c442f..987a9af) and fixes | 987a9af |
| 2026-11-30 | Independent review round 5 (diff 987a9af..5b06be2) and fixes | 5b06be2, 6229f1d |
| 2026-11-29 (local) | Publication gate (PUBLISH AFTER FIXES: 2 major, 6 minor), fixes and gate record | ac5ad74 |
| 2026-11-30 | Independent review round 6 (diff 5b06be2..ac5ad74) and record fixes | ac5ad74 |
| 2026-11-30 | Independent review round 7 (diff 8904d35..efc24ba, Corollary 14) | efc24ba |
| 2026-11-29 | Independent review rounds 8 to 10 (diffs 31246a8..9fae209, 9fae209..9e5f6ff, 9e5f6ff..e56245d: writing fixes, round 8 corrections, Limitations) | 9fae209, 9e5f6ff, e56245d |
| 2026-11-30 | Independent review round 11 (diff e56245d..cee394f, heading keys) | cee394f |
| 2026-11-30 | Version 1.0 released; version 1.0.1 adds the DOI | tags v1.0, v1.0.1 of the public repository |
| 2026-12-01 | Version 1.0.2 drafted: `evidence/` in the archive, credit for the question, README DOI line; no result changes | the commit that adds this row |
| 2026-12-05 | Version 1.0.3: names and the Use of AI statement only (neutral section anchors and identifier lines in `paper.md`, the two scripts in `code/` renamed, the statement names the models and both months); no result changes | the commit that adds this row |

The review and check records, the prior-art search records and the source map are kept in the working repository and are not part of this archive. The certificate scripts and their archived outputs are in `code/` and `evidence/`.

## Records and one decision

- Citations. Theorem numbers in [RS72] and [RS75] were not checked against the books. Nelson's commutator theorem is cited in the paper as [RS75, Section X.5] (gate finding 6); its number, Theorem X.37, is confirmed by the published quotation of the theorem in arXiv:1509.03997, Appendix D, and not against the book. One secondary source numbers it X.36; the statement used is quoted in Lemma 0, Step 5, so the use does not depend on the number. The other three citations name a chapter or a theorem with a descriptive phrase.
- [GT12] checked on 2026-11-30 against Crossref, DOI 10.1007/s00605-011-0286-4: title "On the structure of analytic vectors for the Schrödinger representation", Monatshefte für Mathematik, volume 167, pages 61-80, authors Garg and Thangavelu, first published online 2011-02-13. Matches the bibliography entry (the DOI landing page itself was not opened).
- Prior work: the search record states each source, date, query count and finding. The Zulip search ran before 02:23 UTC on 2026-11-30 (the record file was committed at 02:23 UTC); the paper writes "2026-11-30 (UTC)" and the tool's note file keeps its own date line.
- Machine-checked statements: `lean/README.md` and `lean/axioms.txt` (propext, Classical.choice, Quot.sound only); the comparator check and its logs are in `evidence/lean-comparator/`.
- Scripts: `code/constants_certificate.py` and `code/constants_crosscheck.py` certify the numerical constants; their outputs are archived in `evidence/`.

## Authorship

- The question comes from the author's own earlier work, A one-mode quantization of the clock bound on a null cone, and its sensitivity to operator ordering (doi:10.5281/zenodo.24575468), where it is the open question of Section 7. The idea of the note, its scope (unconditional results only; Theorem C as an equivalence, not a proof at the candidate width) and the choice to publish it as a separate note are the author's.
- Derivations, proof checks, literature search, Lean code and drafting were done by Claude Opus 5.5, Claude Sonnet 5.5 and Claude Fable 5.2 (Anthropic) under the author's direction, in November and December 2026. Independent reviewers, separate Claude sessions, wrote the review rounds and the publication gate. The paper discloses this in its "Use of AI" section. Claude is not a named author.
- Named author: Michaël Perreault (ORCID 0009-0003-0017-7658). Consent to the text and to publication: the author's go for the first release is recorded (2026-11-30).
- No other person's idea or text is used. Prior work by others is cited in the paper.

LICENSE text and title/author agreement checked by eye on 2026-11-30 (not script-checked).
