---
title: "Analytic vectors and Gaussian growth for $g(Q)+g(P)$"
description: "For A = g(Q)+g(P) with g(x) = x tanh(x/delta), we prove that the vacuum is an analytic vector at every delta, that it lies in the domain of e^{TA} for T below pi delta/2 with an explicit bound, and that the Gaussian bound is equivalent to linear drift of the mean of |Q| and to finiteness of a moment radius."
author: "Michaël Perreault"
date: "2026-12-20"
format: "article"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "Analytic vectors and Gaussian growth"
header-includes:
  - \newtheorem{proposition}{Proposition}
  - \newtheorem*{conjecture}{Open problem}
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Let $[Q,P]=i$, let $\psi_0$ be the vacuum of one mode, and let $A=g(Q)+g(P)$ with $g(x)=x\tanh(x/\delta)$. We prove three things. First, $\psi_0$ is an analytic vector of $A$ for every $\delta>0$. Second, $\psi_0$ lies in the domain of $e^{TA}$ for every $T<\pi\delta/2$, with an explicit bound whose leading term is $2T^2$; the spectral tail of $A$ in the vacuum is therefore at most exponential at rate $\pi\delta$. Third, the Gaussian bound $\|e^{tA}\psi_0\|^2\le e^{\alpha+\beta t^2}$ is equivalent to linear drift of the mean of $|Q|$ in the tilted states, to a bound on a tilted-variance integral, and to finiteness of the moment radius $R$ of the vacuum measure. We add, at the widths $\delta_n=\sqrt{2n/\pi}$ with $n\le11$, the model operator $B=P+g(Q)$, for which $\|e^{sB}\psi_0\|=e^{s^2+O(1+s)}$ there, and a proof that the natural split of the problem into positive and negative frequencies fails there. These results bear on the no-smoothing question, whether $R=\infty$ for every admissible $g$. At the candidate width $\delta_1=\sqrt{2/\pi}$ it stays open whether the drift stays linear for all $t$ (Lemma D); by the third result this is equivalent to $R<\infty$ there. It is proved on $[0,T]$ for each $T<\pi\delta_1/2$, with constants depending on $T$. The motivating no-smoothing question comes from the companion preprint [Per26a]. The primary technical contribution here is the Fourier-symmetric characteristic transport estimate of Theorem 12; the accompanying Lean 4 files formalize the scalar arithmetic of Proposition 17 and the real-variable convexity steps of Theorems 13 and 15, while the operator-theoretic and complex-analytic proofs are given on paper.

**Keywords.** Analytic vectors; Gaussian growth; self-adjoint operators; Nelson's commutator theorem; characteristic transport estimates; moment radius; Lean 4.

*Version 1.1, 2026-12-20. Concept DOI: https://doi.org/10.5281/zenodo.24699270. This work is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

# Introduction {#sec.intro}

Let $[Q,P]=i$ on $L^2(\mathbb R)$, let $\psi_0(x)=\pi^{-1/4}e^{-x^2/2}$ be the vacuum, and let $g$ be real, even and smooth, with $c|x|-C\le g(x)\le C'(1+|x|)$ for some $c>0$, and such that $g(Q)+g(P)$ is essentially self-adjoint on $\mathcal S$. Write $A=g(Q)+g(P)$, and let $\mu$ be the spectral measure of $A$ in the state $\psi_0$. The moments $m_{2n}=\int\lambda^{2n}\,d\mu(\lambda)\in[0,\infty]$ define the radius
$$R=\limsup_{n\to\infty}\Big(\frac{m_{2n}}{n!}\Big)^{1/n}.$$
By Lemma 1 below, $\langle\psi_0,e^{aA^2}\psi_0\rangle$ is finite for $a<1/R$ and infinite for $a>1/R$. We call the following the no-smoothing question; it asks whether $R=\infty$ for every such $g$, that is, whether the vacuum has finite exponential moment $\langle e^{aA^2}\rangle$ for no $a>0$. The question, in the form $R=\infty$, is a conjecture of the companion preprint [Per26a] on a one-mode quantization of the clock bound on a null cone. There it comes from asking whether replacing $|x|$ by a smooth $g$ restores an operator inequality, and $x\tanh(x/\delta)$ is one of four smooth symbols tested numerically.

This note studies one family, $g(x)=x\tanh(x/\delta)$ with $\delta>0$. Here $g$ is analytic in the strip $|\mathrm{Im}\,z|<\pi\delta/2$ and has simple poles at $z=-i\pi\delta(k+\tfrac12)$ and $z=+i\pi\delta(k+\tfrac12)$, $k\ge0$. Put $\kappa_0=\pi\delta^2/2$ and $\delta_n=\sqrt{2n/\pi}$, so that $\kappa_0=n$ at $\delta=\delta_n$. The width $\delta_1=\sqrt{2/\pi}=0.79788\ldots$ is the smallest candidate width of [Per26a], and Proposition 17 shows it is the only $\delta>0$ at which two obstructions to continuing the positive-frequency part of a state into the lower half-plane are both absent (a branch point at each pole of $g$, and poles of a correction term that no zero cancels; Proposition 17 states both precisely). None of Theorems A, B, and C distinguishes $\delta_1$; Lemma 16 and Proposition 17 analyze the lower-half-plane singularity cancellations at $\delta_1$ rather than proving Gaussian growth there: nothing in this note proves the Gaussian bound for $A$ at $\delta_1$, and nothing disproves it. The function $x\tanh(x/\delta_1)$ is a candidate for a finite radius $R$, that is, for a negative answer to the no-smoothing question; this note neither confirms nor excludes it. Section 2 states the results: Theorems A and C and Theorem B(i), (ii) hold at every $\delta>0$, Theorem B(iii) is their case $\delta=\delta_1$, and the one missing step at $\delta_1$, linear drift for all $t\ge0$, is stated as an open problem, called Lemma D. Section 3 gives the proofs, Section 5 lists the statements checked in Lean, and Section 6 the limitations.

**Notation.** $\mathcal S$ is the Schwartz space and $A$ is the closure of $(g(Q)+g(P))|_{\mathcal S}$, which is self-adjoint and nonnegative (Lemma 0, Section 3). The Fourier transform is $\hat f(\xi)=\int f(x)e^{-ix\xi}dx$ and $\mathcal F f=(2\pi)^{-1/2}\hat f$ is unitary, with $\mathcal F g(Q)\mathcal F^{-1}=g(P)$ and $\mathcal F\psi_0=\psi_0$; hence $\mathcal F$ commutes with $A$. For a function $f$ analytic in a lower strip, $(e^{sP}f)(x)=f(x-is)$. We write $G(z)=\int_0^zg$, $w_k=-i\pi\delta(k+\tfrac12)$, $\kappa_k=\kappa_0(2k+1)$, $V=e^{iG(Q)}$, $B=P+g(Q)=V^{-1}PV$ and $h=V\psi_0$. Since $g\ge0$, $A\ge0$ (Lemma 0(e)) and $\mu$ lives on $[0,\infty)$. For a state $u$ we write $\langle g(Q)\rangle=\|g(Q)^{1/2}u\|^2/\|u\|^2$ and $\langle|Q|\rangle=\||Q|^{1/2}u\|^2/\|u\|^2$ (form sense). Since $\tanh<1$, $g\le|x|$, and $m_\infty:=\sup_x(|x|-g(x))=0.27846\,\delta$. Let $T_*=\sup\{T:\psi_0\in D(e^{TA})\}$. For $L>0$ with $\mu([0,L])>0$ put $\psi_L=\mathbf 1_{[0,L]}(A)\psi_0$, $u_L(t)=e^{tA}\psi_L$, $f_L(t)=\ln\|u_L(t)\|^2$, and let $\langle X\rangle_{L,t}$ be the mean of $X$ in the normalised state $u_L(t)/\|u_L(t)\|$ and $\mathrm{Var}_{L,t}(X)=\langle X^2\rangle_{L,t}-\langle X\rangle_{L,t}^2$. Fix $L_0$ with $\mu([0,L_0])\ge\tfrac12$; this $L_0$ is used throughout.

# Main results {#sec.main}

All results are unconditional. Proofs are in Section 3; the number after each statement is the number of the proved statement.

```{=latex}
\renewcommand{\thetheorem}{A}
\begin{theorem}[analytic vector; Theorem 8]\label{thm:A}
```

For every $\delta>0$ and $0<a_0<\pi\delta/2$ let $K=2\max(1,\tan(a_0/\delta))(2/e+a_0^2)$. Then $\psi_0\in D(A^n)$ for all $n$ and $\|A^n\psi_0\|\le(eK/a_0)^n\,n!\,e^{a_0^2/2}$. In particular $\psi_0$ is an analytic vector of $A$, and $\|e^{tA}\psi_0\|\le e^{a_0^2/2}/(1-eKt/a_0)$ for $0\le t<a_0/(eK)$.

```{=latex}
\end{theorem}
\renewcommand{\thetheorem}{\arabic{theorem}}
```

<!-- statement
id: thm-A
label: PROVED
-->

```{=latex}
\begin{proof}
```

This is Theorem 8, proved in Section 3.

```{=latex}
\end{proof}
```

```{=latex}
\newpage
\renewcommand{\thetheorem}{B}
\begin{theorem}[strip bound; Theorems 12 and 13, Corollary 14]\label{thm:B}
```

(i) For every $\delta>0$ and every $T,\varepsilon>0$ with $T+\varepsilon<\pi\delta/2$,
$$\ln\|e^{TA}\psi_0\|^2\le 2(T+\varepsilon)^2+4\delta T+\frac2e\ln\frac{T+\varepsilon}{\varepsilon},$$
and the term $4\delta T$ may be dropped if $T+\varepsilon<\pi\delta/4$. Hence $T_*\ge\pi\delta/2$, and for every $\eta>0$ there is a constant $C_\eta$ with $\mu(A>E)\le C_\eta e^{-(\pi\delta-\eta)E}$ for all $E\ge0$: the vacuum measure has an exponential tail at rate $\pi\delta$.
(ii) For $0\le T<T'<T_*$, $L\ge L_0$ and $0\le t\le T$,
$$\langle|Q|\rangle_{L,t}\le m_\infty+\frac{\ln\|e^{T'A}\psi_0\|^2+\ln2}{4(T'-T)},$$
and $\langle|Q|\rangle_{L,t}\le L_0/2+m_\infty$ for $L<L_0$. Conversely, if $\langle|Q|\rangle_{L,t}\le M$ for all $L\ge L_0$ and $0\le t\le T$, then $T_*\ge T$. So the drift of $\langle|Q|\rangle_{L,t}$ is bounded uniformly in $L\ge L_0$ on $[0,T]$ if $T<T_*$, and only if $T\le T_*$.
(iii) At $\delta=\delta_1$ the drift is bounded uniformly in $L>0$ on $[0,T]$ for every $T<\pi\delta_1/2=\sqrt{\pi/2}=1.25331$. For $L\ge L_0$ the explicit bounds are $3.79$ on $[0,0.5]$ and $11.81$ on $[0,1]$.

```{=latex}
\end{theorem}
\renewcommand{\thetheorem}{\arabic{theorem}}
```

<!-- statement
id: thm-B
label: PROVED
-->

```{=latex}
\begin{proof}
```

This is Theorems 12 and 13 and Corollary 14, proved in Section 3.

```{=latex}
\end{proof}
```

```{=latex}
\renewcommand{\thetheorem}{C}
\begin{theorem}[equivalence, every $\delta>0$; Theorem 15]\label{thm:C}
```

The following are equivalent for every $\delta>0$; the case of interest is $\delta=\delta_1$.
(a) There are $\alpha,\beta$ with $\|e^{tA}\psi_0\|^2\le e^{\alpha+\beta t^2}$ for all $t\ge0$ (the global Gaussian bound).
(b) There are $a,b$ with $\langle|Q|\rangle_{L,t}\le a+bt$ for all $L\ge L_0$ and $t\ge0$ (linear drift).
(c) There are $a',b'$ with $\int_0^t\mathrm{Var}_{L,s}(A)\,ds\le a'+b't$ for all $L\ge L_0$ and $t\ge0$ (the tilted-variance integral).
(d) $R<\infty$.
Under (b), $\|e^{tA}\psi_0\|^2\le e^{4at+2bt^2}$.

```{=latex}
\end{theorem}
\renewcommand{\thetheorem}{\arabic{theorem}}
```

<!-- statement
id: thm-C
label: PROVED
-->

```{=latex}
\begin{proof}
```

This is Theorem 15, proved in Section 3.

```{=latex}
\end{proof}
```

We say $B$ has Gaussian rate $c$ if $\|e^{sB}\psi_0\|\le Ce^{cs^2}$ for all $s\ge0$.

**Remarks.** (1) *The model $B=P+g(Q)$ (Theorem 4, Proposition 5).* For $\delta=\delta_n$, $n\ge1$, $\|e^{sB}\psi_0\|^2\le2\exp(2s^2+2bs+\pi^2\delta^2+2\delta^2m_0)$, where $m_0=0.50747$ is the constant of Lemma 2, with $b=\pi\delta+\delta\ln2$. For $n\le11$ the rate is sharp: $\|e^{sB}\psi_0\|=e^{s^2+O(1+s)}$, the rate $c=1$ holds, and no $c<1$ does. The restriction $n\le11$ (that is $\delta\le e$) comes from the far-field step of Lemma 3.
(2) *The split route fails (Proposition 6).* Write $u_\pm$ for the positive and negative frequency parts. For $\delta=\delta_n$ with $1\le n\le11$ and $t>0$, $V(\psi_0)_+$ and $V(\psi_0)_-$ lie in no $D(e^{tP})$, although their sum $V\psi_0$ lies in all of them. At these widths, and in particular at $\delta_1$, an estimate for $e^{tA}\psi_0$ that places each frequency part in $D(e^{tP})$ cannot work.

```{=latex}
\begin{conjecture}[Lemma D: linear drift at $\delta_1$ for all $t\ge0$]\label{open:D}
```

At $\delta=\delta_1$, do there exist constants $a,b$ such that for every $L>0$ and $t\ge0$
$$\int|x|\,|u_L(t,x)|^2dx\le(a+bt)\,\|u_L(t)\|^2\ ?$$
By Theorem C this is equivalent to the Gaussian bound, and its negation is equivalent to $R=\infty$ at $\delta_1$. It is proved on $[0,T]$ for each $T<\sqrt{\pi/2}$, with constants depending on $T$ (Theorem B(iii)); for $L<L_0$ it holds for all $t$. By Theorem B(ii), its first missing step is $T_*>\pi\delta_1/2$, that is, $\psi_0\in D(e^{TA})$ for some $T>\pi\delta_1/2$. The transport estimate of Theorem 12 needs both the line parameter $r$ and the weight parameter $s$ inside the strip $|\mathrm{Im}\,z|<\pi\delta/2$, because the identity $e^{rP}(gu)=g(\cdot-ir)e^{rP}u$ and Lemma 10 hold only there; on the line $\mathrm{Im}\,z=-\pi\delta/2$ the function $g$ has a pole and $e^{tg}$ has an essential singularity. What is needed is a transport inequality
$$\frac{d}{dt}\mathcal E\le(\partial_r+\partial_s)\mathcal E+C(r,s)\,\mathcal E,\qquad C\ \text{integrable along the characteristic},$$
for a family of weighted norms $\mathcal E(r,s)$ defined on lines beyond $\mathrm{Im}\,z=\pm\pi\delta_1/2$, together with a growth bound of the form $2t^2+O(t)$. Such a family cannot place each frequency part in $D(e^{tP})$ (Proposition 6). At $\delta_1$ such a family might use that $\kappa_0=1$ and that $e^{iG}$ is single valued and meromorphic (Lemma 16 and Proposition 17).

```{=latex}
\end{conjecture}
```

<!-- statement
id: open-D
label: CONJECTURE
-->

# Proofs {#sec.proofs}

## Self-adjointness {#sec.selfadj}

```{=latex}
\setcounter{lemma}{-1}
\begin{lemma}[self-adjointness, cores, positivity; every $\delta>0$]\label{lem:0}
```

Let $A_0=(g(Q)+g(P))|_{\mathcal S}$, let $\phi_k$ ($k\ge0$) be the Hermite functions, with $\phi_0=\psi_0$, and let $\mathcal H$ be their linear span. Let $H_{\mathrm{osc}}$ be the closure of $(Q^2+P^2+1)|_{\mathcal H}$ and $c_1=\sup_{\mathbb R}|g'|$. Then:
(a) $c_1\le\tfrac32$, and for $\psi\in\mathcal S$,
$$\|A_0\psi\|\le\sqrt2\,\|H_{\mathrm{osc}}^{1/2}\psi\|\le\sqrt2\,\|H_{\mathrm{osc}}\psi\|,\qquad\big|\langle A_0\psi,H_{\mathrm{osc}}\psi\rangle-\langle H_{\mathrm{osc}}\psi,A_0\psi\rangle\big|\le2c_1\|H_{\mathrm{osc}}^{1/2}\psi\|^2\le3\|H_{\mathrm{osc}}^{1/2}\psi\|^2.$$
(b) $A_0$ is essentially self-adjoint, so $A=\overline{A_0}$ is self-adjoint and $(A_0)^*=A$.
(c) $\mathcal H$ is a core for $A$, and so is every subspace $D$ with $\mathcal H\subset D\subset D(A)$; in particular $\mathcal S$ is a core.
(d) $D(H_{\mathrm{osc}}^{1/2})\subset D(A)$ and $\|A\varphi\|\le\sqrt2\,\|H_{\mathrm{osc}}^{1/2}\varphi\|$ for $\varphi\in D(H_{\mathrm{osc}}^{1/2})$.
(e) $A\ge0$. Hence $\sigma(A)\subset[0,\infty)$ and $\mu$ lives on $[0,\infty)$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-0
label: PROVED
-->

```{=latex}
\begin{proof}
```

Step 1 (the comparison operator). $(Q^2+P^2)\phi_k=(2k+1)\phi_k$, and $\{\phi_k\}$ is an orthonormal basis of $L^2$. Since $(Q^2+P^2+1\pm i)\mathcal H=\mathcal H$ is dense, $H_{\mathrm{osc}}$ is self-adjoint; it is diagonal in the $\phi_k$ with eigenvalues $2k+2$, so $H_{\mathrm{osc}}\ge2\ge1$, and $\mathcal H$ is a core for $H_{\mathrm{osc}}$ and for $H_{\mathrm{osc}}^{1/2}$ (truncate the Hermite expansion). On $\mathcal S$, $Q^2+P^2+1$ is symmetric and extends the essentially self-adjoint operator $(Q^2+P^2+1)|_{\mathcal H}$, so its closure is again $H_{\mathrm{osc}}$: thus $\mathcal S\subset D(H_{\mathrm{osc}})$, $\mathcal S$ is a core for $H_{\mathrm{osc}}$, and $\langle\psi,H_{\mathrm{osc}}\psi\rangle=\|Q\psi\|^2+\|P\psi\|^2+\|\psi\|^2=\|H_{\mathrm{osc}}^{1/2}\psi\|^2$ for $\psi\in\mathcal S$. Since $H_{\mathrm{osc}}\ge1$, $\|H_{\mathrm{osc}}^{1/2}\psi\|^2=\langle\psi,H_{\mathrm{osc}}\psi\rangle\le\|\psi\|\,\|H_{\mathrm{osc}}\psi\|\le\|H_{\mathrm{osc}}\psi\|^2$. Finally $\mathcal F\phi_k=(-i)^k\phi_k$, so $\mathcal F$ is diagonal in the same basis and $\mathcal F^{-1}H_{\mathrm{osc}}\mathcal F=H_{\mathrm{osc}}$; also $\mathcal F\mathcal S=\mathcal S$, $\|Q\mathcal F^{-1}\psi\|=\|P\psi\|$ and $\|P\mathcal F^{-1}\psi\|=\|Q\psi\|$.
Step 2 (properties of $g$). $x$ and $\tanh(x/\delta)$ have the same sign, so $0\le g(x)\le|x|$. With $u=x/\delta$, $g'(x)=\tanh u+u\,\mathrm{sech}^2u$, and $\cosh^2u\ge1+u^2$ gives $|u|\,\mathrm{sech}^2u\le|u|/(1+u^2)\le\tfrac12$, so $c_1\le\tfrac32$. Since $|g(x)|\le|x|$ and $\mathcal F\mathcal S=\mathcal S$, $\mathcal S\subset D(g(Q))\cap D(g(P))$; as $g(Q)$ and $g(P)=\mathcal Fg(Q)\mathcal F^{-1}$ are self-adjoint, $A_0$ is symmetric.
Step 3 (relative bound). For $\psi\in\mathcal S$, $\|g(Q)\psi\|\le\|Q\psi\|$, and $\|g(P)\psi\|=\|g(Q)\mathcal F^{-1}\psi\|\le\|Q\mathcal F^{-1}\psi\|=\|P\psi\|$. So $\|A_0\psi\|\le\|Q\psi\|+\|P\psi\|\le\sqrt2\,(\|Q\psi\|^2+\|P\psi\|^2)^{1/2}\le\sqrt2\,\|H_{\mathrm{osc}}^{1/2}\psi\|$, and the second inequality in (a) is Step 1.
Step 4 (commutator bound). Let $\psi\in\mathcal S$. Since $g$ is real, $\langle g(Q)\psi,(Q^2+1)\psi\rangle=\int g(x)(x^2+1)|\psi|^2dx$ is real and cancels against its conjugate. Integrating by parts (the boundary terms vanish because $g\bar\psi\psi'$ decays rapidly),
$$\langle g(Q)\psi,P^2\psi\rangle=-\int g\bar\psi\psi''dx=\int(g\bar\psi)'\psi'dx=\int g|\psi'|^2dx+\int g'\bar\psi\psi'dx,$$
so $\langle g(Q)\psi,H_{\mathrm{osc}}\psi\rangle-\langle H_{\mathrm{osc}}\psi,g(Q)\psi\rangle=2i\,\mathrm{Im}\int g'\bar\psi\psi'dx$, of modulus at most $2c_1\|\psi\|\,\|P\psi\|$. For $g(P)$ put $\varphi=\mathcal F^{-1}\psi\in\mathcal S$; by Step 1, $\langle g(P)\psi,H_{\mathrm{osc}}\psi\rangle=\langle g(Q)\varphi,H_{\mathrm{osc}}\varphi\rangle$, so the same bound holds with $\|P\varphi\|=\|Q\psi\|$. Adding, and using $2ab\le a^2+b^2$,
$$\big|\langle A_0\psi,H_{\mathrm{osc}}\psi\rangle-\langle H_{\mathrm{osc}}\psi,A_0\psi\rangle\big|\le2c_1\|\psi\|(\|P\psi\|+\|Q\psi\|)\le c_1\big(2\|\psi\|^2+\|P\psi\|^2+\|Q\psi\|^2\big)\le2c_1\|H_{\mathrm{osc}}^{1/2}\psi\|^2.$$
This proves (a).
Step 5 (commutator theorem). Nelson's commutator theorem [RS75, Section X.5] states: if $H_{\mathrm{osc}}\ge1$ is self-adjoint, $D$ is a core for $H_{\mathrm{osc}}$, and $S_0$ is a symmetric operator with domain $D$ such that $\|S_0\psi\|\le c\|H_{\mathrm{osc}}\psi\|$ and $|\langle S_0\psi,H_{\mathrm{osc}}\psi\rangle-\langle H_{\mathrm{osc}}\psi,S_0\psi\rangle|\le d\|H_{\mathrm{osc}}^{1/2}\psi\|^2$ for $\psi\in D$, then $S_0$ is essentially self-adjoint. By Steps 1, 3 and 4 this applies with $c=\sqrt2$, $d=2c_1\le3$, both to $D=\mathcal S$, $S_0=A_0$ and to $D=\mathcal H$, $S_0=A_0|_{\mathcal H}$. So $\overline{A_0|_{\mathcal H}}\subset\overline{A_0}$ are both self-adjoint; taking adjoints reverses the inclusion, so they are equal. This proves (b) and the first claim of (c). If $\mathcal H\subset D\subset D(A)$, then $\overline{A_0|_{\mathcal H}}\subset\overline{A|_D}\subset A$, and the left end is $A$; this is (c).
Step 6 (domain). Let $\varphi\in D(H_{\mathrm{osc}}^{1/2})$ and take $\psi_n\in\mathcal H$ with $\psi_n\to\varphi$ and $H_{\mathrm{osc}}^{1/2}\psi_n\to H_{\mathrm{osc}}^{1/2}\varphi$ (Step 1). By (a), $(A_0\psi_n)$ is Cauchy, so $\varphi\in D(A)$ and $\|A\varphi\|=\lim\|A_0\psi_n\|\le\sqrt2\,\|H_{\mathrm{osc}}^{1/2}\varphi\|$. This is (d).
Step 7 (positivity). For $\psi\in\mathcal S$, $\langle\psi,A_0\psi\rangle=\int g|\psi|^2dx+\int g|\mathcal F^{-1}\psi|^2d\xi\ge0$, since $g\ge0$. For $\varphi\in D(A)$ take $\psi_n\in\mathcal S$ with $\psi_n\to\varphi$ and $A_0\psi_n\to A\varphi$ (by (b)); then $\langle\varphi,A\varphi\rangle=\lim\langle\psi_n,A_0\psi_n\rangle\ge0$. A nonnegative self-adjoint operator has spectrum in $[0,\infty)$, and $\mu$ is carried by $\sigma(A)$. This is (e).

```{=latex}
\end{proof}
```

**Remark.** The proof uses only that $g$ is real and $C^1$ with $g'$ bounded, and, for (e), that $g\ge0$. Then $|g(x)|\le|g(0)|+c_1|x|$, Step 3 holds with $2(|g(0)|+c_1)$ in place of $\sqrt2$, and Steps 4 to 6 are unchanged (for $g$ not even, $g(P)=\mathcal F\tilde g(Q)\mathcal F^{-1}$ with $\tilde g(x)=g(-x)$, which has the same $c_1$ and $|\tilde g(0)|=|g(0)|$). Every such $g$ therefore gives an operator $g(Q)+g(P)$ that is essentially self-adjoint on $\mathcal S$ and on $\mathcal H$.


## Moment criterion {#sec.moment}

```{=latex}
\setcounter{lemma}{0}
\begin{lemma}[moment criterion]\label{lem:1}
```

For $a>0$, $\langle\psi_0,e^{aA^2}\psi_0\rangle=\sum_na^nm_{2n}/n!\in[0,\infty]$. It is finite for $a<1/R$ and infinite for $a>1/R$. In particular $R=\infty$ if and only if $\langle e^{aA^2}\rangle=\infty$ for every $a>0$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-1
label: PROVED
-->

```{=latex}
\begin{proof}
```

$e^{a\lambda^2}=\sum a^n\lambda^{2n}/n!$ has nonnegative terms, so integration against $\mu$ and summation exchange (Tonelli). The right side is a power series in $a$ with nonnegative coefficients $m_{2n}/n!$, and its radius of convergence is $1/R$ by the root test.

```{=latex}
\end{proof}
```

## The modulus of $e^{iG}$ {#sec.modulus}

```{=latex}
\setcounter{lemma}{1}
\begin{lemma}[modulus of $e^{iG}$, every $\delta>0$]\label{lem:2}
```

For $x\ne0$ real and $y\ge0$, continue $G$ along the vertical segment from $x$ to $x-iy$ (it meets no pole). Then
$$\mathrm{Re}\,(iG(x-iy))=\int_0^y\mathrm{Re}\,g(x-i\sigma)\,d\sigma\le(y+\pi\delta)|x|+\delta y\ln2+\delta^2m_0,$$
with $m_0=\int_{\pi/3}^{\pi/2}(-\ln\cos u-\ln2)\,du=0.50747$. If $\kappa_0$ is a positive integer, $e^{iG}$ is analytic in the closed lower half-plane and the bound holds on all of $\{\mathrm{Im}\,z\le0\}$ by continuity.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-2
label: PROVED
-->

```{=latex}
\begin{proof}
```

$\frac{d}{d\sigma}iG(x-i\sigma)=g(x-i\sigma)$ and $G(x)$ is real, which gives the identity. With $a=2x/\delta$, $b=2\sigma/\delta$ and $W=\cosh a+\cos b$, $\tanh((x-i\sigma)/\delta)=(\sinh a-i\sin b)/W$, so $\mathrm{Re}\,g=T_1+T_2$ with $T_1=x\sinh a/W\ge0$ and $T_2=-\sigma\sin b/W$.
(T1) $T_1$ has period $\pi\delta$ in $\sigma$, and over one period its integral is $x\sinh a\,(\delta/2)\,2\pi/\sinh|a|=\pi\delta|x|$. Hence $\int_0^yT_1\le(y/(\pi\delta)+1)\pi\delta|x|=(y+\pi\delta)|x|$.
(T2) $\frac{d}{d\sigma}\ln W=-(2/\delta)\sin b/W$, so $T_2=(\delta/2)\,\sigma\,\frac{d}{d\sigma}\ln W$, and integration by parts gives $\int_0^yT_2=(\delta/2)\int_0^y[\ln W(y)-\ln W(\sigma)]d\sigma$. Since $(c+1)/(c+t)$ decreases in $c\ge1$ for $t\le1$, $W(y)/W(\sigma)\le(\cosh a+1)/(\cosh a+\cos b)\le2/(1+\cos b)=1/\cos^2(\sigma/\delta)$. So $\int_0^yT_2\le\delta^2\int_0^{y/\delta}(-\ln|\cos u|)\,du$. The function $-\ln|\cos u|-\ln2$ has zero mean on each half period, is negative on $[0,\pi/3)$ and positive on $(\pi/3,\pi/2)$, and is symmetric under $u\to\pi-u$; hence its partial integrals from $0$ are at most $m_0$. Thus $\int_0^yT_2\le\delta y\ln2+\delta^2m_0$.
Single-valuedness: the monodromy of $e^{iG}$ around $w_k$ is $e^{2\pi i\kappa_k}$, which is $1$ for all $k$ when $\kappa_0$ is an integer.

```{=latex}
\end{proof}
```

```{=latex}
\setcounter{lemma}{2}
\begin{lemma}[far field of $e^{iG}$, every $\delta>0$]\label{lem:3}
```

For $x\ne0$ and $Y\ge0$, with $G$ continued along the vertical segment from $x$ to $x-iY$,
$$\big|\mathrm{Re}\,iG(x-iY)-Y|x|\big|\le E(x,Y):=\frac{2|x|Y+Y^2}{e^{2|x|/\delta}-1}.$$
If $\delta\le e$ and $|x|\ge x_Y:=\delta(1+\ln(2+Y))$, then $E(x,Y)\le1$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-3
label: PROVED
-->

```{=latex}
\begin{proof}
```

Let $x>0$ and $w=(x-i\sigma)/\delta$. Then $\tanh w-1=-2/(e^{2w}+1)$ and $|e^{2w}+1|\ge e^{2x/\delta}-1$, so $|g(x-i\sigma)-(x-i\sigma)|\le2(x+\sigma)/(e^{2x/\delta}-1)$. Since $\mathrm{Re}(x-i\sigma)=x$, $|\mathrm{Re}\,g(x-i\sigma)-x|\le2(x+\sigma)/(e^{2x/\delta}-1)$. Integrate over $\sigma\in[0,Y]$, using $\mathrm{Re}\,iG(x-iY)=\int_0^Y\mathrm{Re}\,g(x-i\sigma)d\sigma$ (Lemma 2). For $x<0$ use $g(z)=g(-z)$ and $g(\bar z)=\overline{g(z)}$, so $\mathrm{Re}\,g(x-i\sigma)=\mathrm{Re}\,g(|x|-i\sigma)$.
For the second claim put $\phi(x)=e^{2x/\delta}-1-2xY-Y^2$, so $E\le1$ iff $\phi\ge0$. With $L=1+\ln(2+Y)$: $e^{2L}=e^2(2+Y)^2$, and $\ln(2+Y)\le(2+Y)/e$ gives $2\delta LY\le2eY+2Y(2+Y)$ for $\delta\le e$. So $\phi(\delta L)\ge e^2(4+4Y+Y^2)-1-3Y^2-(2e+4)Y>0$. Also $\phi$ is convex and $\phi'(\delta L)=(2/\delta)e^2(2+Y)^2-2Y>0$, so $\phi\ge0$ on $[x_Y,\infty)$.

```{=latex}
\end{proof}
```

## The model operator $B$ {#sec.model}

```{=latex}
\setcounter{theorem}{3}
\begin{theorem}[Gaussian growth for $B$ at $\delta_n$]\label{thm:4}
```

Let $\delta=\delta_n$, $n\ge1$, let $B=V^{-1}PV$ (self-adjoint; it equals $P+g(Q)$ on $V^{-1}\mathcal S$), $h=V\psi_0$ and $b=\pi\delta+\delta\ln2$. For every $s\ge0$, $\psi_0\in D(e^{sB})$ and
$$\|e^{sB}\psi_0\|^2=\|h(\cdot-is)\|^2\le2\exp\big(2s^2+2bs+\pi^2\delta^2+2\delta^2m_0\big).$$
The vacuum measure $\mu_B$ of $B$ satisfies $\mu_B(\lambda>E)\le2e^{\pi^2\delta^2+2\delta^2m_0}e^{-(E-b)^2/2}$ for $E\ge b$, and the momentum density obeys $|\hat h(\xi)|\le2^{3/2}\pi^{1/4}e^{\pi^2\delta^2/2+\delta^2m_0}e^{-(\xi-b)^2/4}$ for $\xi\ge b$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-4
label: PROVED
-->

```{=latex}
\begin{proof}
```

By Lemma 2, $h$ is analytic in $\mathrm{Im}\,z\le0$ and
$$|h(x-iy)|=\pi^{-1/4}e^{(y^2-x^2)/2}|e^{iG(x-iy)}|\le\pi^{-1/4}\exp\big(y^2/2-x^2/2+(y+\pi\delta)|x|+\delta y\ln2+\delta^2m_0\big).$$
So $h$ decays like a Gaussian along horizontal lines, uniformly for $y$ in compact sets, and Cauchy's theorem on rectangles gives $(h(\cdot-iy))^\wedge(\xi)=e^{y\xi}\hat h(\xi)$ (Paley-Wiener theorem for a strip, [RS75, Chapter IX]). Hence $e^{s\xi}\hat h\in L^2$, that is $h\in D(e^{sP})$ and $\|e^{sP}h\|=\|h(\cdot-is)\|$. Since $e^{sB}=V^{-1}e^{sP}V$ with $V$ unitary, the first claim follows. For the norm use $\int e^{-x^2+2\beta|x|}dx\le2\sqrt\pi\,e^{\beta^2}$ with $\beta=s+\pi\delta$ and collect terms. Tail: Chebyshev gives $\mu_B(\lambda>E)\le e^{-2sE}\|e^{sB}\psi_0\|^2$; take $s=(E-b)/2$. Momentum density: $|\hat h(\xi)|\le e^{-y\xi}\|h(\cdot-iy)\|_{L^1}$; bound the $L^1$ norm in the same way, with $\int e^{-x^2/2+\beta|x|}dx\le2\sqrt{2\pi}\,e^{\beta^2/2}$, and take $y=(\xi-b)/2$.

```{=latex}
\end{proof}
```

```{=latex}
\setcounter{proposition}{4}
\begin{proposition}[model norms, two-sided]\label{prop:5}
```

Let $\delta=\delta_n$ with $1\le n\le11$ (that is $\delta\le e$; the far-field step of Lemma 3 is proved only there), $0\le y\le Y$, and $N(Y,y):=\int|h(x-iY)|^2e^{-2y|x|}dx$. With $C_1(Y):=\max\{1,\ \pi\delta x_Y+\delta Y\ln2+\delta^2m_0\}$:
(a) $N(Y,y)\le2\exp\big(Y^2+(Y-y)^2+2C_1(Y)\big)$ for all $0\le y\le Y$;
(b) $N(Y,y)\ge\exp\big(Y^2+(Y-y)^2-2\big)$ whenever $Y-y\ge x_Y$.
In particular $\ln\|e^{sB}\psi_0\|^2=\ln N(s,0)=2s^2+O(1+s)$. So $c=1$ is the sharp Gaussian rate for $B$ at every $\delta_n$ with $n\le11$: it holds (by the near/far split below) and no $c<1$ holds, and $\|e^{sB}\psi_0\|=e^{s^2+O(1+s)}$. Reaching $c=1$ with a constant, $\|e^{sB}\psi_0\|^2\le Ce^{2s^2}$, needs a near/far split: the near field $|x|<x_s$ contributes at most $\pi^{-1/2}\,2x_s\,e^{s^2+2sx_s+2C_1(s)}=e^{s^2+O(s\ln s)}$, which is $o(e^{2s^2})$, and the far field contributes at most $2e^{2s^2+2}$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-5
label: PROVED
-->

```{=latex}
\begin{proof}
```

$|h(x-iY)|^2=\pi^{-1/2}e^{Y^2-x^2}e^{2\mathrm{Re}\,iG(x-iY)}$. (a) For $|x|\ge x_Y$, Lemma 3 gives $\mathrm{Re}\,iG\le Y|x|+1$. For $0<|x|<x_Y$, Lemma 2 gives $\mathrm{Re}\,iG\le(Y+\pi\delta)|x|+\delta Y\ln2+\delta^2m_0\le Y|x|+\pi\delta x_Y+\delta Y\ln2+\delta^2m_0$. So $\mathrm{Re}\,iG\le Y|x|+C_1(Y)$ for all $x\ne0$, and
$N\le\pi^{-1/2}e^{Y^2+2C_1}\int e^{-x^2+2(Y-y)|x|}dx\le2e^{Y^2+(Y-y)^2+2C_1}$, from $\int e^{-x^2+2bx}dx=\sqrt\pi\,e^{b^2}$.
(b) For $|x|\ge x_Y$, $\mathrm{Re}\,iG\ge Y|x|-1$, so $N\ge2\pi^{-1/2}e^{Y^2-2+(Y-y)^2}\int_{x_Y}^\infty e^{-(x-(Y-y))^2}dx$, and the last integral is at least $\sqrt\pi/2$ when $Y-y\ge x_Y$. The statement on $B$ is (a) and (b) at $y=0$ (for $s\ge x_s$; for $s<x_s$ both sides are bounded), with $\|e^{sB}\psi_0\|=\|h(\cdot-is)\|$ from Theorem 4.

```{=latex}
\end{proof}
```

## The split route {#sec.split}

```{=latex}
\setcounter{proposition}{5}
\begin{proposition}[the positive and negative frequency parts; $\delta_n$ with $n\le11$]\label{prop:6}
```

Let $c_0=\sqrt2\,\pi^{1/4}$, so $\hat\psi_0(\xi)=c_0e^{-\xi^2/2}$, and $(\psi_0)_+(z)=(2\pi)^{-1}c_0I(z)$ with $I(z)=\int_0^\infty e^{-\xi^2/2+iz\xi}d\xi$, an entire function.
(a) For $z=x-iY$, $Y\ge0$: $|I(z)-i/z|\le K(Y)/|z|^2$ with $K(Y)=\int_0^\infty|1-\xi^2|e^{-\xi^2/2+Y\xi}d\xi$. Hence $|(\psi_0)_+(x-iY)|\ge c_0/(4\pi|z|)$ for $|z|\ge2K(Y)$.
(b) Let $\delta=\delta_n$ with $1\le n\le11$ (that is $\delta\le e$; the proof uses the far-field step of Lemma 3) and $v_0=e^{iG}(\psi_0)_+$, analytic in the closed lower half-plane. For every $Y>0$, $\int|v_0(x-iY)|^2e^{-2Y|x|}dx$ is finite, and for every $0\le y<Y$, $\int|v_0(x-iY)|^2e^{-2y|x|}dx$ is infinite. Consequently, with $X_Y$ the space of functions with finite weighted norms $\int|f(x-iy')|^2e^{-2y'|x|}dx$ on all lines $0\le y'\le Y$, $v_0\in X_Y$ for every $Y$, while $e^{tP}v_0$ (whose line $y'$ carries $v_0(\cdot-i(y'+t))$) lies in no $X_y$, for every $t>0$ and $y\ge0$.
(c) Let $\delta$ be as in (b). Then $V(\psi_0)_+$ is not in $D(e^{tP})$ for any $t>0$, and neither is $V(\psi_0)_-$. Their sum $V\psi_0=h$ is in $D(e^{tP})$ for every $t$ (Theorem 4). So the $1/|x|$ tails of the two frequency parts cancel exactly in the model, and no estimate that needs $Vu_+$ and $Vu_-$ separately in $D(e^{tP})$ can hold.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-6
label: PROVED
-->

```{=latex}
\begin{proof}
```

(a) Integrate by parts with $e^{iz\xi}=d(e^{iz\xi})/(iz)$; the boundary terms at infinity vanish because $|e^{iz\xi}|=e^{Y\xi}$. This gives $I=i/z+J/(iz)$ with $J=\int\xi e^{-\xi^2/2}e^{iz\xi}d\xi$, and a second integration by parts (boundary terms zero) gives $J=-(1/(iz))\int(1-\xi^2)e^{-\xi^2/2}e^{iz\xi}d\xi$, so $|J|\le K(Y)/|z|$. The lower bound follows from $|I|\ge1/|z|-K/|z|^2$.
(b) By the proof of Proposition 5(a), $|e^{iG(x-iY)}|\le e^{Y|x|+C_1(Y)}$, and $|(\psi_0)_+(x-iY)|\le(2\pi)^{-1}c_0\min(I_0(Y),1/|z|+K/|z|^2)$ with $I_0(Y)=\int e^{-\xi^2/2+Y\xi}d\xi$; this is square integrable against $e^{-2Y|x|}e^{2Y|x|}$, so the first integral is finite. For $|x|\ge\max(x_Y,2K(Y))$, Lemma 3 and (a) give $|v_0(x-iY)|\ge e^{Y|x|-1}c_0/(4\pi(|x|+Y))$, so the second integrand is at least a constant times $e^{2(Y-y)|x|}/(|x|+Y)^2$, which is not integrable.
(c) Suppose $f=V(\psi_0)_+\in D(e^{tP})$. For a Gabor atom $k(x)=e^{-(x-a)^2/2+ibx}$ ($a,b$ real), $k$ is entire with Gaussian decay on lines, so $k\in D(e^{tP})$ with $(e^{tP}k)(x)=k(x-it)$. Then $\langle k,e^{tP}f\rangle=\langle e^{tP}k,f\rangle=\int k^*(x+it)v_0(x)\,dx$ with $k^*(z)=\overline{k(\bar z)}$. On the rectangle with corners $-\Lambda,\Lambda,\Lambda-it,-\Lambda-it$ the product $k^*(z+it)v_0(z)$ is analytic and on the vertical sides bounded by $e^{-(\Lambda-|a|)^2/2+t\Lambda+t^2+|b|t+C_1(t)}$ (by $|e^{iG(x-iy)}|\le e^{y|x|+C_1(y)}$ with $C_1$ nondecreasing, and $|(\psi_0)_+(x-iy)|\le\pi^{-1/4}e^{y^2/2}$ from (b)), which tends to $0$; so the integral equals $\int k^*(x)v_0(x-it)\,dx$. Hence $e^{-(x-a)^2/2}(e^{tP}f-v_0(\cdot-it))$ is an $L^1$ function whose Fourier transform vanishes, for every $a$, and $e^{tP}f=v_0(\cdot-it)$ almost everywhere. By (b) at $y=0$, $v_0(\cdot-it)\notin L^2$, a contradiction. For $V(\psi_0)_-$ use $(\psi_0)_-=\psi_0-(\psi_0)_+$ and that $V\psi_0(\cdot-it)=h(\cdot-it)$ is in $L^2$ with Gaussian decay.

```{=latex}
\end{proof}
```

## Analytic vector {#sec.analytic}

```{=latex}
\setcounter{lemma}{6}
\begin{lemma}[the supremum of $|\tanh|$ on a line]\label{lem:7}
```

For $0\le b<\pi\delta/2$, $T(b):=\sup_{x\in\mathbb R}|\tanh((x-ib)/\delta)|=\max(1,\tan(b/\delta))$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-7
label: PROVED
-->

```{=latex}
\begin{proof}
```

$|\tanh(u+iv)|^2=(\cosh2u-\cos2v)/(\cosh2u+\cos2v)$. As a function of $c=\cosh2u\ge1$ this is increasing if $\cos2v\ge0$ (supremum $1$ as $c\to\infty$) and decreasing if $\cos2v<0$ (supremum $\tan^2v$ at $c=1$).

```{=latex}
\end{proof}
```

```{=latex}
\setcounter{theorem}{7}
\begin{theorem}[exponential moments at every $\delta$]\label{thm:8}
```

For $a>0$ let $\mathcal A_a$ be the set of $\varphi\in L^2$ with an analytic continuation to $\{|\mathrm{Im}\,z|<a\}$ such that $N_a(\varphi)^2:=\sup_{|r|+|s|<a}\int e^{2sx}|\varphi(x-ir)|^2dx$ is finite. Fix $0<a_0<\pi\delta/2$ and $K=2T(a_0)(2/e+a_0^2)$. Then $\psi_0\in D(A^n)$ for all $n$,
$$\|A^n\psi_0\|\le(eK/a_0)^n\,n!\,e^{a_0^2/2},$$
and for $0\le t<a_0/(eK)$, $\|e^{tA}\psi_0\|\le e^{a_0^2/2}/(1-eKt/a_0)$. Hence $T_*\ge t_0(\delta):=\sup_{a_0}a_0/(eK(a_0))>0$, and $\mu(A>E)\le\|e^{tA}\psi_0\|^2e^{-2tE}$ for $t<t_0$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-8
label: PROVED
-->

```{=latex}
\begin{proof}
```

Step 1 ($g(Q)$). Let $0<a<a'\le a_0$, $\varepsilon=a'-a$ and $\varphi\in\mathcal A_{a'}$. The poles of $g$ nearest to $\mathbb R$ are at $\pm i\pi\delta/2$, so $g\varphi$ is analytic on $\{|\mathrm{Im}\,z|<a'\}$. For $|r|+|s|<a$, $|g(x-ir)|\le T(a)(|x|+|r|)$ (Lemma 7), and $|x|\le(e\varepsilon)^{-1}(e^{\varepsilon x}+e^{-\varepsilon x})$. Since $|r|+|s\pm\varepsilon|<a'$, Minkowski's inequality gives $\big(\int e^{2sx}|g\varphi|^2(x-ir)dx\big)^{1/2}\le T(a)(2/(e\varepsilon)+a)N_{a'}(\varphi)$. So $N_a(g(Q)\varphi)\le T(a)(2/(e\varepsilon)+a)N_{a'}(\varphi)$.
Step 2 ($\mathcal F$ preserves $N$). For $\varphi\in\mathcal A_{a'}$, $e^{s'x}\varphi\in L^1$ for $|s'|<a'$ (Cauchy-Schwarz against $e^{-\eta|x|}$), so $\hat\varphi$ is analytic on $\{|\mathrm{Im}\,\zeta|<a'\}$ with $\hat\varphi(\xi-ir)=(e^{-rx}\varphi)^\wedge(\xi)$. The function $f=e^{-rx}\varphi$ continues to $\{|\mathrm{Im}\,z|<a'-|r|\}$ with $|f(x-i\sigma)|=e^{-rx}|\varphi(x-i\sigma)|$, uniformly in $L^2$ on closed substrips. By the Paley-Wiener theorem for strips ([RS75, Chapter IX]), $(f(\cdot-i\sigma))^\wedge=e^{\sigma\xi}\hat f$, so $\int e^{2s\xi}|\hat\varphi(\xi-ir)|^2d\xi=2\pi\int e^{-2rx}|\varphi(x-is)|^2dx$. The map $(r,s)\mapsto(s,-r)$ preserves $\{|r|+|s|<a'\}$, so $N_{a'}(\mathcal F\varphi)=N_{a'}(\varphi)$; reflection $x\to-x$ preserves $N$ too, hence so does $\mathcal F^{-1}$.
Step 3 ($A$). By Steps 1 and 2, $N_a(g(P)\varphi)=N_a(\mathcal Fg(Q)\mathcal F^{-1}\varphi)\le T(a)(2/(e\varepsilon)+a)N_{a'}(\varphi)$. Finiteness of $N_{a'}(\varphi)$ gives $x\varphi$ and $\xi\hat\varphi$ in $L^2$, so $\varphi\in D(g(Q))\cap D(g(P))$. The operator $g(Q)+g(P)$ on $D(g(Q))\cap D(g(P))$ is symmetric and extends $A|_{\mathcal S}$, so it is contained in $(A|_{\mathcal S})^*=A$ (Lemma 0(b)); hence $A\varphi=g(Q)\varphi+g(P)\varphi$. Since $a\varepsilon\le a_0^2$, $N_a(A\varphi)\le(K/\varepsilon)N_{a'}(\varphi)$.
Step 4 (iteration). $N_{a_0}(\psi_0)^2=\sup e^{r^2+s^2}$ over $|r|+|s|<a_0$, which is $e^{a_0^2}$. For $0<a<a_0$ and $a_k=a_0-k(a_0-a)/n$, Step 3 applied $n$ times gives $\psi_0\in D(A^n)$ and $\|A^n\psi_0\|\le N_a(A^n\psi_0)\le(Kn/(a_0-a))^ne^{a_0^2/2}$. Let $a\to0$ and use $n^n\le e^nn!$. Finally, by the spectral theorem and Minkowski's inequality in $L^2(\mu)$ for the series $e^{t\lambda}=\sum(t\lambda)^n/n!$, whose terms are nonnegative on the spectrum since $A\ge0$ (Lemma 0(e)), $\|e^{tA}\psi_0\|\le\sum t^n\|A^n\psi_0\|/n!$. The tail bound is Chebyshev's.

```{=latex}
\end{proof}
```

The same proof applies to every even $g$, real on $\mathbb R$ and analytic in a strip $|\mathrm{Im}\,z|<d$, with $|g(x-ir)|\le T(r)(|x|+|r|)$ for a function $T$ bounded on $[0,a_0]$, $a_0<d$; it does not use $\delta_1$. It settles the domain question $T_*>0$ at every $\delta$; what remains open is the growth rate as $t\to\infty$.

## The tilted variance {#sec.tilted}

```{=latex}
\setcounter{proposition}{8}
\begin{proposition}[tilted variance identity, truncated; every $\delta$]\label{prop:9}
```

Let $L>0$ with $\mu([0,L])>0$ (otherwise $\psi_L=0$). Then $u_L(t)=e^{tA}\psi_L$ is defined for all real $t$ and lies in $D(A^k)$ for all $k$; $\mathcal Fu_L=u_L$; $f_L$ is smooth and convex on $\mathbb R$; and
$$f_L'(t)=2\langle A\rangle_{L,t}=4\langle g(Q)\rangle_{L,t},\qquad f_L''(t)=4\,\mathrm{Var}_{L,t}(A),$$
where $\mathrm{Var}_{L,t}(A)=\langle A^2\rangle_{L,t}-\langle A\rangle_{L,t}^2$. As $L\to\infty$, $f_L(t)$ increases to $\ln\|e^{tA}\psi_0\|^2\in[0,\infty]$ for every $t\ge0$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-9
label: PROVED
-->

```{=latex}
\begin{proof}
```

$f_L(t)=\ln\int_{[0,L]}e^{2t\lambda}d\mu(\lambda)$ for a finite measure on a compact set, so all derivatives pass under the integral; $f_L'=2\mathbb E(\lambda)$ and $f_L''=4\mathrm{Var}(\lambda)$ under the probability measure proportional to $e^{2t\lambda}d\mu$ on $[0,L]$, which is the spectral measure of $A$ in $u_L(t)/\|u_L(t)\|$. $\mathcal F$ is unitary and $\mathcal FA\mathcal F^{-1}=A$, so $\mathcal F$ commutes with $\mathbf 1_{[0,L]}(A)$ and $e^{tA}$, and $\mathcal F\psi_0=\psi_0$ gives $\mathcal Fu_L=u_L$. For $w\in D(A)$ take $w_n\in\mathcal S$ with $w_n\to w$ and $Aw_n\to Aw$ ($\mathcal S$ is a core, Lemma 0(c)). On $\mathcal S$, $\langle w_n,Aw_n\rangle=\|g(Q)^{1/2}w_n\|^2+\|g(P)^{1/2}w_n\|^2$, and each term is at most $\langle w_n,Aw_n\rangle$; applied to $w_n-w_m$ this shows that $g(Q)^{1/2}w_n$ and $g(P)^{1/2}w_n$ are Cauchy, and since these operators are closed, $\langle w,Aw\rangle=\|g(Q)^{1/2}w\|^2+\|g(P)^{1/2}w\|^2$. If $\mathcal Fw=w$, then $\|g(P)^{1/2}w\|=\|\mathcal Fg(P)^{1/2}\mathcal F^{-1}w\|=\|g(Q)^{1/2}w\|$, so $\langle w,Aw\rangle=2\langle w,g(Q)w\rangle$. Take $w=u_L(t)$. The last claim is monotone convergence. \qedhere

```{=latex}
\end{proof}
```

## The strip bound {#sec.strip}

```{=latex}
\setcounter{lemma}{9}
\begin{lemma}[real part of $g$ in the strip; every $\delta>0$]\label{lem:10}
```

For $x$ real and $|r|<\pi\delta/2$, with $u=|x|/\delta$,
$$\mathrm{Re}\,g(x-ir)\le|x|+\delta\,\frac{2u}{e^{2u}-1}<|x|+\delta,$$
and $\mathrm{Re}\,g(x-ir)\le|x|$ if $|r|\le\pi\delta/4$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-10
label: PROVED
-->

```{=latex}
\begin{proof}
```

With $a=2x/\delta$, $b=2r/\delta$ and $W=\cosh a+\cos b>0$ ($|b|<\pi$), $\tanh((x-ir)/\delta)=(\sinh a-i\sin b)/W$, so $\mathrm{Re}\,g(x-ir)=T_1+T_2$ with $T_1=x\sinh a/W$ and $T_2=-r\sin b/W$. $T_2\le0$ since $r$ and $\sin b$ have the same sign for $|b|<\pi$. If $\cos b\ge0$, $T_1\le|x|\tanh|a|\le|x|$; this is the case $|r|\le\pi\delta/4$. If $\cos b=-k$ with $0<k<1$, then $T_1-|x|=|x|(k-e^{-|a|})/(\cosh a-k)$. The derivative in $k$ of $(k-e^{-|a|})/(\cosh a-k)$ is $(\cosh a-e^{-|a|})/(\cosh a-k)^2\ge0$, so $T_1-|x|\le|x|(1-e^{-2u})/(\cosh2u-1)=\delta ue^{-u}/\sinh u=\delta\,2u/(e^{2u}-1)<\delta$.

```{=latex}
\end{proof}
```

**Regularisation.** Fix $0<\rho<\pi\delta/2$ and, for $N>\rho$, put $w_N(z)=(1+z^2/N^2)^{-1}$ and $g_N=gw_N$. Then $g_N$ is analytic and bounded on the closed strip $S_\rho=\{|\mathrm{Im}\,z|\le\rho\}$ (since $|g(x-ir)|\le\max(1,\tan(\rho/\delta))(|x|+\rho)$ by Lemma 7, and $|w_N(x-ir)|\le N^2/(N^2-\rho^2+x^2)$), even, real on $\mathbb R$, and $|g_N|\le|g|$ on $\mathbb R$. With $\theta_N=(1-\rho^2/N^2)^{-1}$, $|w_N|\le\theta_N$ on $S_\rho$ and $|\arg w_N(x-ir)|\le2|x||r|/(N^2-r^2+x^2)\le\rho/(N^2-\rho^2)^{1/2}$. On $S_\rho$, $|\mathrm{Im}\,g|$ is bounded by a constant $C_I(\rho)$: $\mathrm{Im}\,g(x-ir)=-(x\sin b+r\sinh a)/W$ and $W\ge\cosh a-\max(0,-\cos(2\rho/\delta))>0$. From $\mathrm{Re}(gw)\le|w|\big((\mathrm{Re}\,g)_++|\mathrm{Im}\,g|\,|\arg w|\big)$ and Lemma 10,
$$(R_N)\qquad\mathrm{Re}\,g_N(x-ir)\le\theta_N(|x|+c)+\eta_N\quad(|r|\le\rho),$$
with $c=\delta$ ($c=0$ if $\rho\le\pi\delta/4$) and $\eta_N=\theta_NC_I(\rho)\rho(N^2-\rho^2)^{-1/2}\to0$. The operator $A_N:=g_N(Q)+g_N(P)$ is bounded and self-adjoint, commutes with $\mathcal F$, with parity and with complex conjugation, and $A_N\varphi\to A\varphi$ for $\varphi\in\mathcal S$ (dominated convergence in $x$ and in $\xi$). Since $\mathcal S$ is a core for $A$ (Lemma 0(c)) and $A_N$ is bounded, $\mathcal S$ is a common core, so $A_N\to A$ in the strong resolvent sense ([RS72, Theorem VIII.25], convergence theorem for a common core).

```{=latex}
\setcounter{lemma}{10}
\begin{lemma}[square norms; Fourier symmetry]\label{lem:11}
```

Let $X_\rho$ be the space of $\varphi\in L^2$ with an analytic continuation to $\{|\mathrm{Im}\,z|<\rho\}$ such that $\|\varphi\|_\rho^2:=\sup_{|r|,|s|<\rho}\int e^{2sx}|\varphi(x-ir)|^2dx$ is finite.
(a) $X_\rho$ is a Banach space, $\psi_0\in X_\rho$, and $A_N$ is bounded on $X_\rho$.
(b) For $\varphi\in X_\rho$ and $|r|,|s|<\rho$, $\int e^{2sx}|\varphi(x-ir)|^2dx=(2\pi)^{-1}\int e^{2r\xi}|\hat\varphi(\xi+is)|^2d\xi$.
(c) Let $u\in X_\rho$ be even, real on $\mathbb R$ and $\mathcal F$-invariant, and put $\mathcal E(r,s):=\int\cosh(2sx)|u(x-ir)|^2dx$ and $D_N(r,s):=2\int\cosh(2sx)\,\mathrm{Re}\,g_N(x-ir)\,|u(x-ir)|^2dx$. Then $\mathcal E(r,s)=\mathcal E(s,r)=\mathcal E(|r|,|s|)$, $\mathcal E(r,s)\ge\max\big(\|u\|^2,\int|u(x-ir)|^2dx\big)$, and
$$2\,\mathrm{Re}\int\cosh(2sx)\,\overline{u(x-ir)}\,(A_Nu)(x-ir)\,dx=D_N(r,s)+D_N(s,r).$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-11
label: PROVED
-->

```{=latex}
\begin{proof}
```

(a) Cauchy sequences converge in $L^2(e^{2sx}dx)$ on every line and, by the mean value property on discs, locally uniformly on the strip; the limit is analytic and has finite norm by Fatou's lemma. $\|\psi_0\|_\rho^2=\sup e^{r^2+s^2}=e^{2\rho^2}$. For multiplication by $g_N$, $e^{rP}(g_N\varphi)=g_N(\cdot-ir)e^{rP}\varphi$ (strip Paley-Wiener theorem, [RS75, Chapter IX], as in Theorem 8, Step 2), so $\|g_N(Q)\varphi\|_\rho\le\sup_{S_\rho}|g_N|\,\|\varphi\|_\rho$. For $g_N(P)$ use (b): the Fourier transform of $g_N(P)\varphi$ is $g_N\hat\varphi$, continued to the strip, so the same bound holds.
(b) Put $w(x)=e^{sx}\varphi(x-ir)$. Shifting the contour back to $\mathbb R$ (the lines are uniformly in $L^2$ with the weights, which is the hypothesis of the strip theorem) gives $\hat w(\xi)=e^{isr}e^{r\xi}\hat\varphi(\xi+is)$; then Plancherel.
(c) With $\hat u=(2\pi)^{1/2}\mathcal Fu=(2\pi)^{1/2}u$, (b) gives $\int e^{2sx}|u(x-ir)|^2dx=\int e^{2r\xi}|u(\xi+is)|^2d\xi$. Reality gives $|u(\bar z)|=|u(z)|$ and evenness gives $u(-z)=u(z)$; averaging the identity over $s\to-s$ and $r\to-r$ gives $\mathcal E(r,s)=\mathcal E(s,r)$, and the other symmetries are the same two facts. $\cosh\ge1$ gives $\mathcal E(r,s)\ge\mathcal E(r,0)=\mathcal E(0,r)\ge\mathcal E(0,0)=\|u\|^2$. For the last identity, the $g_N(Q)$ part is $D_N(r,s)$ because $(g_Nu)(x-ir)=g_N(x-ir)u(x-ir)$. For the $g_N(P)$ part let $v=e^{rP}u$ and write $\cosh(2sQ)=(e^{2sQ}+e^{-2sQ})/2$; the Fourier transform of $e^{sQ}g_N(P)v$ is $g_N(\xi+is)\hat v(\xi+is)$ and that of $e^{sQ}v$ is $\hat v(\xi+is)$, with $\hat v(\xi+is)=e^{r(\xi+is)}(2\pi)^{1/2}u(\xi+is)$. So the real part of the inner product of $e^{sQ}v$ with $e^{sQ}g_N(P)v$ is $\int e^{2r\xi}\mathrm{Re}\,g_N(\xi+is)|u(\xi+is)|^2d\xi$. By reality of $u$ and of $g_N$ on $\mathbb R$ this equals the same integral at $\xi-is$, and by evenness it equals it with $e^{-2r\xi}$; the $s\to-s$ term is the same. Summing, the $g_N(P)$ part is $2\int\cosh(2r\xi)\mathrm{Re}\,g_N(\xi-is)|u(\xi-is)|^2d\xi=D_N(s,r)$.

```{=latex}
\end{proof}
```

```{=latex}
\setcounter{theorem}{11}
\begin{theorem}[strip bound; every $\delta>0$]\label{thm:12}
```

$T_*\ge\pi\delta/2$. More precisely, for $T,\varepsilon>0$ with $T+\varepsilon<\pi\delta/2$,
$$\|e^{TA}\psi_0\|^2\le\exp\big(2(T+\varepsilon)^2+4cT\big)\Big(\frac{T+\varepsilon}{\varepsilon}\Big)^{2/e},$$
with $c=\delta$, and $c=0$ if $T+\varepsilon<\pi\delta/4$. Hence $\mu(A>E)\le\|e^{tA}\psi_0\|^2e^{-2tE}$ for every $t<\pi\delta/2$: the vacuum tail of $A$ decays at least like $e^{-(\pi\delta-\eta)E}$ for every $\eta>0$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-12
label: PROVED
-->

```{=latex}
\begin{proof}
```

Choose $\rho$ with $T+\varepsilon<\rho<\pi\delta/2$ ($\rho\le\pi\delta/4$ in the case $c=0$, possible because $T+\varepsilon<\pi\delta/4$ strictly), and $N>\rho$ so large that $\rho_1:=\theta_NT+\varepsilon<\rho$. Since $A_N$ is bounded on $X_\rho$ (Lemma 11(a)), $u_N(t):=\sum_nt^nA_N^n\psi_0/n!$ converges in $X_\rho$ and in $L^2$, equals $e^{tA_N}\psi_0$, and $t\mapsto u_N(t)$ is $C^1$ into $X_\rho$. $u_N(t)$ is even, real and $\mathcal F$-invariant, since $\psi_0$ is and $A_N$ commutes with parity, conjugation and $\mathcal F$. Let $\mathcal E(r,s,t)$ be the function of Lemma 11(c) for $u=u_N(t)$. It is $C^1$ on $(-\rho,\rho)^2\times\mathbb R$: the $t$-derivative comes from the $C^1$ dependence in $X_\rho$; the $s$-derivative $2\int x\sinh(2sx)|u(x-ir)|^2dx$ is obtained by differentiating under the integral, dominated by a multiple of $e^{2\rho'|x|}|u(x-ir)|^2$ with $|s|<\rho'<\rho$; the $r$-derivative is the $s$-derivative of the symmetric form $\mathcal E(s,r)$; continuity of these in $(r,s,t)$ is dominated convergence again. By Lemma 11(c), $\frac{d}{dt}\mathcal E=D_N(r,s)+D_N(s,r)$. For $0<r,s<\rho$, $(R_N)$ gives
$$D_N(r,s)\le2\theta_N\int\cosh(2sx)|x||u(x-ir)|^2dx+2(\theta_Nc+\eta_N)\mathcal E(r,s).$$
Now $\cosh(2sx)|x|=|x|\sinh(2s|x|)+|x|e^{-2s|x|}$ and $2|x|e^{-2s|x|}\le1/(es)$; the first piece integrates to $\partial_s\mathcal E(r,s)$ and the second to at most $\mathcal E(r,0)/(es)\le\mathcal E(r,s)/(es)$. So
$$D_N(r,s)\le\theta_N\partial_s\mathcal E+\Big(\frac{\theta_N}{es}+2\theta_Nc+2\eta_N\Big)\mathcal E,$$
and, using $\mathcal E(r,s)=\mathcal E(s,r)$, $D_N(s,r)\le\theta_N\partial_r\mathcal E+\big(\theta_N/(er)+2\theta_Nc+2\eta_N\big)\mathcal E$. Along the characteristic $r(t)=s(t)=\rho_1-\theta_Nt$, $0\le t\le T$ (which stays in $[\varepsilon,\rho_1]$), $\Phi(t):=\mathcal E(r(t),s(t),t)$ satisfies
$$\Phi'(t)=\partial_t\mathcal E-\theta_N(\partial_r+\partial_s)\mathcal E\le\Big(\frac{2\theta_N}{e(\rho_1-\theta_Nt)}+4\theta_Nc+4\eta_N\Big)\Phi(t),$$
since the transport terms cancel exactly. Integrating, $\Phi(T)\le\Phi(0)(\rho_1/\varepsilon)^{2/e}e^{(4\theta_Nc+4\eta_N)T}$, and $\Phi(0)=\int\cosh(2\rho_1x)\pi^{-1/2}e^{-x^2+\rho_1^2}dx=e^{2\rho_1^2}$. With $\Phi(T)\ge\|u_N(T)\|^2$ (Lemma 11(c)),
$$\|e^{TA_N}\psi_0\|^2\le\exp\big(2\rho_1^2+(4\theta_Nc+4\eta_N)T\big)(\rho_1/\varepsilon)^{2/e}=:M_N.$$
Limit: for $K>0$ let $f_K(\lambda)=\min(e^{2T\lambda},K)$, bounded and continuous. Strong resolvent convergence gives $\langle\psi_0,f_K(A_N)\psi_0\rangle\to\langle\psi_0,f_K(A)\psi_0\rangle$ ([RS72, Theorem VIII.20], convergence of bounded continuous functions under strong resolvent convergence), and $\langle\psi_0,f_K(A_N)\psi_0\rangle\le\|e^{TA_N}\psi_0\|^2\le M_N$. As $N\to\infty$, $\theta_N\to1$, $\eta_N\to0$ and $\rho_1\to T+\varepsilon$, so $\int f_Kd\mu\le\exp(2(T+\varepsilon)^2+4cT)((T+\varepsilon)/\varepsilon)^{2/e}$; let $K\to\infty$ (monotone convergence). The tail bound is Chebyshev's.

```{=latex}
\end{proof}
```

**Remarks.** (i) The exponent $2(T+\varepsilon)^2$ is the model value $2s^2$ of $\ln\|e^{sB}\psi_0\|^2$ (Proposition 5). Its leading term matches the model value; on a bounded range this says nothing about the large-$t$ growth, and the $(2/e)\ln(1/\varepsilon)$ term dominates near the end of the range. (ii) The proof uses only Lemma 10 and the strip of analyticity of $g$; it holds at every $\delta$ and does not distinguish $\delta_1$. (iii) It replaces the factorial loss of Theorem 8 (nested strips, Cauchy estimates) by an exact cancellation: $g(Q)$ raises the weight in $x$ at the rate at which the weight is spent, and $g(P)$, by Fourier invariance, does the same in the line parameter.

## Drift and the domain of $e^{TA}$ {#sec.drift}

```{=latex}
\setcounter{theorem}{12}
\begin{theorem}[drift and domain; every $\delta$]\label{thm:13}
```

(a) If $0\le T<T'<T_*$, then for $L\ge L_0$ and $0\le t\le T$,
$$\langle|Q|\rangle_{L,t}\le m_\infty+\frac{\ln\|e^{T'A}\psi_0\|^2+\ln2}{4(T'-T)},$$
and for $0<L<L_0$, $\langle|Q|\rangle_{L,t}\le L_0/2+m_\infty$ for all $t$.
(b) Conversely, if for some $T>0$ and $M$, $\langle|Q|\rangle_{L,t}\le M$ for all $L\ge L_0$ and $0\le t\le T$, then $\|e^{tA}\psi_0\|^2\le e^{4Mt}$ for $0\le t\le T$, so $T_*\ge T$.
Hence the set of $T$ for which the drift bound holds on $[0,T]$ (some $a,b$, uniformly in $L$) is $[0,T_*)$ or $[0,T_*]$; on a bounded interval "$a+bt$" is the same as "bounded".

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-13
label: PROVED
-->

```{=latex}
\begin{proof}
```

(a) For $L\ge L_0$, $f_L(0)=\ln\mu([0,L])\ge-\ln2$; $f_L$ is convex and increasing ($A\ge0$, Lemma 0(e)), and $f_L(T')\le\ln\|e^{T'A}\psi_0\|^2$ (Proposition 9). So for $t\le T$, $f_L'(t)\le(f_L(T')-f_L(t))/(T'-t)\le(\ln\|e^{T'A}\psi_0\|^2+\ln2)/(T'-T)$; the numerator is nonnegative because $\|e^{T'A}\psi_0\|\ge\|\psi_0\|=1$. Then $\langle|Q|\rangle_{L,t}\le\langle g(Q)\rangle_{L,t}+m_\infty=f_L'(t)/4+m_\infty$ (Proposition 9). No constant depends on $L$. For $L<L_0$, $\langle|Q|\rangle_{L,t}\le\langle A\rangle_{L,t}/2+m_\infty\le L_0/2+m_\infty$, because $\langle A\rangle_{L,t}=2\langle g(Q)\rangle_{L,t}$ and the spectrum of $u_L(t)$ lies in $[0,L_0]$.
(b) $g\le|x|$ gives $f_L'\le4M$, and $f_L(0)\le0$, so $f_L(t)\le4Mt$; let $L\to\infty$ (Proposition 9).

```{=latex}
\end{proof}
```

```{=latex}
\setcounter{corollary}{13}
\begin{corollary}[{drift on $[0,T]$ at $\delta_1$, every $T<\sqrt{\pi/2}$}]\label{cor:14}
```

At $\delta=\delta_1$, for every $T<\pi\delta_1/2=\sqrt{\pi/2}=1.25331$ there are $a(T),b(T)$ (indeed $b=0$) with $\langle|Q|\rangle_{L,t}\le a(T)$ for all $L>0$ and $0\le t\le T$. Explicitly, for $L\ge L_0$ and $t\le T<T'<\sqrt{\pi/2}$,
$$\langle|Q|\rangle_{L,t}\le0.2222+\frac{\Gamma(T')+\ln2}{4(T'-T)},\qquad\Gamma(T'):=\min_{\varepsilon}\Big[2(T'+\varepsilon)^2+4cT'+\frac2e\ln\frac{T'+\varepsilon}{\varepsilon}\Big],$$
the minimum over $\varepsilon>0$ with $T'+\varepsilon<\pi\delta_1/2$, and $c$ as in Theorem 12. Evaluating the right side gives at most $3.79$ on $[0,0.5]$ and $11.81$ on $[0,1]$ for $L\ge L_0$ (certified values $3.7835$ and $11.801$, rounded up). For $L<L_0$ the bound of Theorem 13(a) applies, and $L_0$ may be taken to be $2\langle A\rangle_{\psi_0}\le4/\sqrt\pi$ (Markov's inequality, with $\langle A\rangle_{\psi_0}=2\langle g(Q)\rangle_{\psi_0}\le2\langle|Q|\rangle_{\psi_0}=2/\sqrt\pi$), so that $L_0/2+m_\infty\le1.36$, below $3.79$.

```{=latex}
\end{corollary}
```

<!-- statement
id: cor-14
label: PROVED
-->

```{=latex}
\begin{proof}
```

Theorem 12 bounds $\ln\|e^{T'A}\psi_0\|^2$ by $\Gamma(T')$; insert in Theorem 13(a), with $m_\infty=0.2222$ at $\delta_1$.

```{=latex}
\end{proof}
```

## Equivalence {#sec.equiv}

```{=latex}
\setcounter{theorem}{14}
\begin{theorem}[equivalence; every $\delta$]\label{thm:15}
```

The following are equivalent.
(a) There are $\alpha,\beta$ with $\|e^{tA}\psi_0\|^2\le e^{\alpha+\beta t^2}$ for all $t\ge0$.
(b) There are $a,b$ with $\langle|Q|\rangle_{L,t}\le a+bt$ for all $L\ge L_0$ and $t\ge0$.
(c) There are $a',b'$ with $\int_0^t\mathrm{Var}_{L,s}(A)\,ds\le a'+b't$ for all $L\ge L_0$ and $t\ge0$.
(d) $R<\infty$.
Under (b), $\|e^{tA}\psi_0\|^2\le e^{4at+2bt^2}$. Under (a), $m_{2n}\le e^\alpha n!\,\beta^n$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-15
label: PROVED
-->

```{=latex}
\begin{proof}
```

\(b) implies (a): by Proposition 9 and $g\le|x|$, $f_L'=4\langle g(Q)\rangle_{L,t}\le4(a+bt)$, and $f_L(0)\le0$, so $f_L(t)\le4at+2bt^2$; let $L\to\infty$ (Proposition 9, last sentence).

\(a) implies (b): $\alpha\ge0$ because the bound holds at $t=0$. Recall $\mu([0,L_0])\ge\frac12$. $f_L'\ge0$ ($A\ge0$, Lemma 0(e)), so $f_L\ge f_L(0)\ge-\ln2$, and $f_L\le\ln\|e^{tA}\psi_0\|^2\le\alpha+\beta t^2$. By convexity, for $t\ge1$, $f_L'(t)\le(f_L(2t)-f_L(t))/t\le\alpha+\ln2+4\beta t$, and for $t\le1$, $f_L'(t)\le f_L'(1)$. With $|x|\le g(x)+m_\infty$ this gives (b) with $a=m_\infty+(\alpha+\ln2+4\beta)/4$ and $b=\beta$.

\(b) iff (c): $\int_0^t\mathrm{Var}_{L,s}(A)\,ds=(f_L'(t)-f_L'(0))/4$ (Proposition 9), and $0\le f_L'(0)=2\langle A\rangle_{\psi_L}/\|\psi_L\|^2\le4\langle A\rangle_{\psi_0}$ for $L\ge L_0$ (here $\langle A\rangle_{\psi_0}<\infty$ by Theorem 8). From (b), $f_L'(t)/4\le a+bt$ gives (c) with $a'=a$, $b'=b$; from (c), $\langle|Q|\rangle_{L,t}\le f_L'(t)/4+m_\infty\le\langle A\rangle_{\psi_0}+a'+b't+m_\infty$.

\(a) implies (d): Chebyshev gives $\mu(A>E)\le e^{\alpha-E^2/\beta}$ (take $t=E/\beta$). Hence $m_{2n}=\int_0^\infty2nE^{2n-1}\mu(A>E)\,dE\le e^\alpha n!\,\beta^n$, and $R\le\beta$.

\(d) implies (a): if $R<\infty$, take $0<a'<1/R$ (any $a'>0$ if $R=0$). By Lemma 1, $M=\langle e^{a'A^2}\rangle=\sum a'^nm_{2n}/n!<\infty$ (the $m_{2n}$ are finite by Theorem 8). Pointwise $2t\lambda\le a'\lambda^2+t^2/a'$, so $\|e^{tA}\psi_0\|^2=\int e^{2t\lambda}d\mu\le Me^{t^2/a'}$, which is (a) with $\alpha=\ln M$ and $\beta=1/a'$.

```{=latex}
\end{proof}
```

**Consequence for Lemma D.** *Lemma D* is the open problem of Section 2: constants $a,b$ with $\int|x||u_L(t,x)|^2dx\le(a+bt)\|u_L(t)\|^2$ for every $L>0$ and $t\ge0$. For $L<L_0$ it follows from the case $L\ge L_0$: the spectrum of $u_L(t)$ lies in $[0,L_0]$, so $\int|x||u_L(t,x)|^2dx\le(L_0/2+m_\infty)\|u_L(t)\|^2$; and when $\psi_L=0$ the inequality reads $0\le0$. So Lemma D is statement (b) of Theorem 15. The model value is $b=1$, by matching $2t^2$ through $\|\cdot\|^2\le e^{4at+2bt^2}$; it is not a consequence of Proposition 5, which gives the norm asymptotics for $B$, not a drift bound for a tilted state of $A$. By Theorem 15, the negation of Lemma D (for some sequence $L_k,t_k$ the drift grows faster than linearly) holds if and only if $R=\infty$.

## The candidate width {#sec.width}

```{=latex}
\setcounter{lemma}{15}
\begin{lemma}[the image factor at $\delta_1$]\label{lem:16}
```

For every $\delta>0$, $g(z+i\pi\delta)=g(z)+i\pi\delta\tanh(z/\delta)$ ($\tanh$ has period $i\pi$), so on any simply connected domain where both sides are analytic
$$E_1(z):=\exp\big(i[G(z)-G(z+i\pi\delta)]\big)=C\cosh(z/\delta)^{2\kappa_0}.$$
At $\delta=\delta_1$ ($2\kappa_0=2$) both sides are entire and single valued, $C=-4$, and for every $j\ge1$
$$E_j(z):=\exp\big(i[G(z)-G(z+i\pi\delta j)]\big)=(-4)^j\cosh(z/\delta)^{2j},$$
so $|E_j(x-iy)|\le4^j\cosh(x/\delta)^{2j}\le4^je^{2j|x|/\delta}$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-16
label: PROVED
-->

```{=latex}
\begin{proof}
```

$\frac{d}{dz}$ of $iG(z)-iG(z+i\pi\delta)$ is $i(g(z)-g(z+i\pi\delta))=\pi\delta\tanh(z/\delta)=\pi\delta^2\frac{d}{dz}\ln\cosh(z/\delta)$, and $\pi\delta^2=2\kappa_0$. At $\delta_1$, $e^{iG}$ is meromorphic and single valued on $\mathbb C$ (Lemma 2 and its mirror in the upper half-plane), so $E_1/\cosh^2$ is entire and constant. $C=E_1(0)=e^{-iG(i\pi\delta)}$. Along the imaginary axis, with $z=i\sigma$, $iG(iy)=\int_0^y\sigma\tan(\sigma/\delta)\,d\sigma$ (principal value at the pole $i\pi\delta/2$), and integration by parts gives $|e^{-iG(i\pi\delta)}|=\exp\big(-\delta^2\int_0^\pi\ln|\cos u|\,du\big)=\exp(\pi\delta^2\ln2)=4$; going around the simple pole of $g$ at $i\pi\delta/2$ contributes $e^{i\pi\kappa_0}=-1$, so $C=-4$. $E_j$ is the product of $E_1(z+i\pi\delta l)$ for $l=0,\ldots,j-1$, and $\cosh(z/\delta+i\pi l)=(-1)^l\cosh(z/\delta)$. The modulus bound uses $|\cosh(a+ib)|^2=\cosh^2a-\sin^2b$.

```{=latex}
\end{proof}
```

Continuing $u_+$ into the lower half-plane meets two singular mechanisms: branching of $e^{-iG}$ at the $w_k$ when $\kappa_k$ is not an integer (first order), and poles of $m(P)u_+$, where $m(\xi)=g(\xi)-\xi$, at the images $w_k-2ij/\delta$ that no zero of $e^{iG}$ cancels (second order).

```{=latex}
\setcounter{proposition}{16}
\begin{proposition}[where the two singular mechanisms vanish]\label{prop:17}
```

On positive frequencies $m(\xi):=g(\xi)-\xi=-2\xi\sum_{j\ge1}(-1)^{j+1}e^{-2j\xi/\delta}$, so for $u_+$ continued to the lower half-plane,
$$m(P)u_+(z)=2i\sum_{j\ge1}(-1)^{j+1}u_+'(z+2ij/\delta).$$
Let $u_+=e^{-iG}v$ with $v$ analytic in $\mathrm{Im}\,z\le0$. At $\delta=\delta_n$, $u_+$ has poles of order $\kappa_k$ at $w_k$ and $m(P)u_+$ has poles of order $\kappa_k+1$ at the images $w_k-2ij/\delta$.
(a) $e^{iG}$ is single valued in the lower half-plane (the first-order mechanism is absent) if and only if $\kappa_0\in\{1,2,\ldots\}$.
(b) Every image lands on a zero of $e^{iG}$ (its only zeros are the $w_k$, of order $\kappa_k$) if and only if $2/\delta$ is a positive integer multiple of $\pi\delta$, that is, if and only if $1/\kappa_0\in\{1,2,\ldots\}$; it then lands on $w_{k+j/\kappa_0}$.
(c) Both hold if and only if $\kappa_0=1$, that is $\delta=\delta_1$. At $\delta_1$ the zero order at the image, $2(k+j)+1$, exceeds the pole order $2k+2$ by $2j-1\ge1$, and by Lemma 16
$$e^{iG}\,m(P)u_+(z)=2i\sum_{j\ge1}(-1)^{j+1}(-4)^j\cosh(z/\delta)^{2j}\,(v'-igv)(z+i\pi\delta j),\qquad g(z+i\pi\delta j)=(z+i\pi\delta j)\tanh(z/\delta),$$
so every lower-half-plane term is an entire function times a value of $v$ (or $v'$) on a line $\pi\delta j$ shallower.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop-17
label: PROVED
-->

```{=latex}
\begin{proof}
```

\(a) Lemma 2 and the monodromy $e^{2\pi i\kappa_k}$. (b) The image depth is $\pi\delta(k+\tfrac12)+2j/\delta=\pi\delta(k+\tfrac12+j/\kappa_0)$, which is a depth $\pi\delta(k'+\tfrac12)$ if and only if $j/\kappa_0$ is an integer, for every $j\ge1$, that is $1/\kappa_0\in\{1,2,\ldots\}$. (c) follows from (a), (b) and Lemma 16; the shift direction is $z\to z+2ij/\delta$, into the upper half-plane for real $z$.

```{=latex}
\end{proof}
```

**Reading.** At $\delta_1$ every image pole is cancelled by a zero of $e^{iG}$ of higher order, and at no other $\delta>0$ are both mechanisms absent. This is the sense in which $\delta_1$ is the candidate width. It is a statement about the singularity calculus, not a proof of the Gaussian bound.

# Prior work {#sec.prior}

The question, the class of symbols $g$ and the symbol $x\tanh(x/\delta)$ come from the author's earlier study [Per26a]. That study tests four smooth symbols numerically for one mode, singles out the widths with $\pi\delta^2/2$ a positive integer, the smallest being $\delta_1$, as candidate exceptions, and names a bound $\|e^{tA}\psi_0\|\le Ce^{ct^2}$ as what would decide them. It proves the case $R=\infty$ of Lemma 1. It proves nothing on analytic vectors of $g(Q)+g(P)$ or on the growth of $\|e^{tA}\psi_0\|$. A search of arXiv (math-ph, math.FA, math.SP, quant-ph; 2026-11-30) found Garg and Thangavelu [GT12] on analytic and entire vectors of the Schrödinger representation, Mnatsakanova, Salynskiy and Vernov [MSV11] on a regularity criterion for the canonical commutation relations via analytic vectors, and Zellner [Ze15] on analytic vectors for semibounded representations of oscillator groups. It found no result on analytic vectors of $g(Q)+g(P)$, on the growth of $\|e^{tA}\psi_0\|$, or on a drift criterion for it.

The framework used here is Nelson's theorem on analytic vectors [Ne59, RS75]. A general web search (2026-11-30) for sums of functions of position and momentum with exponential or Gaussian bounds found nothing beyond this framework.

An arXiv search of semirelativistic Hamiltonians with $|x|$ and $|p|$ (2026-11-30) found spectral studies and no analytic-vector or semigroup-growth statements.

A search of GitHub code and repositories (2026-11-30) found the formalisation of Nelson's theorem in leanprover-community/physlib (its Nelson analytic-vector module at master ef0190f). It proves the general statement for symmetric `LinearPMap` and contains nothing on $g(Q)+g(P)$.

A search of Mathlib (master 98f3735; 2026-11-30) found `LinearPMap` adjoints and self-adjointness and Hermite polynomials. It found no analytic vectors, no Nelson theorem, no unbounded functional calculus and no harmonic oscillator. A search of the Lean Zulip archive (messages to 25 October 2026; searched 2026-11-30 UTC) found no topic that treats analytic vectors of an operator.

\newpage

# Machine-checked statements {#sec.checked}

The following statements are machine-checked in Lean 4 (toolchain v4.36.0, Mathlib at commit fc4f59e577feb1a4956671bc04ac18aaaf8cd842 from `lake-manifest.json`; the files `Uniqueness.lean` and `Convexity.lean` are in `lean/`). The Lean files formalise the scalar arithmetic of Proposition 17 and the real-variable convexity steps of Theorems 13 and 15; the operator-theoretic, spectral, and complex-analytic arguments (including Lemma 0, Theorems 4, 8, and 12, and Propositions 5, 6, and 9) are proved on paper.

| What Lean proves | Lean name |
|:------------------------------------------|:-------------------------------|
| Scalar step of Proposition 17(b): for $\delta>0$, $2/\delta$ is a positive integer multiple of $\pi\delta$ if and only if $1/\kappa_0$ is a positive integer | `prop16b` (`condB_iff`) |
| Arithmetic of Proposition 17(c): for $\delta>0$, $\kappa_0$ a positive integer and $1/\kappa_0$ a positive integer hold together if and only if $\kappa_0=1$ if and only if $\delta=\sqrt{2/\pi}$ | `prop16c` (`condA_and_condB_iff`, `kappa0_eq_one_iff`) |
| Identities used in Proposition 17(b) and the statement of (c): the image depth $\pi\delta(k+\tfrac12)+2j/\delta=\pi\delta(k+\tfrac12+j/\kappa_0)$, and $2(k+j)+1=(2k+2)+(2j-1)$ with $2j-1\ge1$ | `image_depth`, `order_gap` |
| Real-variable step of Theorems 13 and 15: for $f$ convex on $[0,\infty)$ with $f'=2E$ and $0\le t<s$, $2E(t)\le(f(s)-f(t))/(s-t)$ | `ConvexDrift.slope_bound` |
| Real-variable step of Theorem 13(a): for such $f$ and $E\ge0$, $-c\le f(0)$, $f(T')\le F$ and $0\le t\le T<T'$, $2E(t)\le(F+c)/(T'-T)$ | `ConvexDrift.drift_bound` |
| Real-variable step of Theorem 15, (a) implies (b): for such $f$ with $f(t)\le\alpha+\beta t^2$, $2E(t)\le(\alpha+c+4\beta)+4\beta t$ | `ConvexDrift.quad_to_linear` |
| Real-variable step of Theorem 15, (b) implies (a), and of Theorem 13(b): for such $f$ with $f(0)\le0$ and $E(t)\le2(a+bt)$, $f(t)\le4at+2bt^2$ | `ConvexDrift.linear_to_quad` |

: Machine-checked statements in Lean 4 covering the scalar arithmetic of Proposition 17 and the real-variable convexity steps of Theorems 13 and 15 (the operator-theoretic and complex-analytic proofs are given on paper).

The Lean names `prop16b` and `prop16c` refer to Proposition 17(b) and (c).

`#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound` for each of these.

The remaining statements are proved on paper in this note.

# Limitations {#sec.limits}

Theorems A and C and Theorem B(i), (ii) hold at every $\delta>0$ and do not distinguish $\delta_1$; B(iii) is their case $\delta=\delta_1$. Theorem C is an equivalence: it proves neither side at $\delta_1$. The sharpness statement for $B$ and the failure of the split route (Proposition 6(b), (c)) are proved for $\delta_n$ with $n\le11$ only. The drift bound at $\delta_1$ is proved on $[0,T]$ for $T<\sqrt{\pi/2}$ and not beyond. The no-smoothing question for $g(x)=x\tanh(x/\delta)$ is open.

# Concluding remarks {#sec.concluding}

This note records partial progress on the no-smoothing question posed in the companion preprint [Per26a] for $A = g(Q) + g(P)$ with $g(x) = x\tanh(x/\delta)$. While Lemma 0 (Nelson's commutator theorem), Theorem 8 (nested-strip Cauchy estimates), and Theorem 15 (convexity of the log moment generating function and Chebyshev bounds) apply standard functional-analytic and convexity techniques, the primary technical contribution is the characteristic transport estimate of Theorem 12. Along the characteristic $r(t) = s(t) = \rho_1 - \theta_N t$, the weight gained by $g(Q)$ in $x$ and by $g(P)$ (via Fourier invariance) in the line parameter cancels exactly against the transport terms, yielding $T_* \ge \pi\delta/2$ and an exponential vacuum tail at rate $\pi\delta$.

The target question of whether the moment radius $R$ is finite at the candidate width $\delta_1 = \sqrt{2/\pi}$ (Lemma D) remains open. None of Theorems A, B, and C distinguishes $\delta_1$; Lemma 16 and Proposition 17 explain why $\delta_1$ is the unique candidate where both lower-half-plane singularity mechanisms cancel, without establishing Gaussian growth there. The Lean 4 formalization (`lean/NoSmoothing/Uniqueness.lean` and `Convexity.lean`) covers the scalar arithmetic of Proposition 17 and the real-variable convexity steps of Theorems 13 and 15, while the operator-theoretic, spectral, and complex-analytic arguments in this note are proved on paper.

# Code and data {#sec.code .unnumbered}

The code and data are archived at https://github.com/mik-tf/analytic-vectors-gaussian-growth (DOI: 10.5281/zenodo.24699270): the Lean files in `lean/`, the scripts that certify the numerical constants in `code/` and their outputs in `evidence/`: `evidence/round5-checks.json` and `evidence/constants-crosscheck.txt` for the two scripts, and `evidence/lean-comparator/` for the Lean comparator check, which confirms that the eight Lean theorems of the table above prove exactly the statements in `Challenge.lean`, under the kernel nanoda and the default Lean kernel, with only the axioms `propext`, `Classical.choice` and `Quot.sound` (the files `Challenge.lean`, `Solution.lean` and `comparator.json`, a short `README.md`, and the logs `comparator.log`, `build.log` and `axiomcheck.log` in `evidence/lean-comparator/logs/`, with host names removed). Every statement is proved in the text; the scripts check the numerical constants only.

# Use of AI {#sec.ai .unnumbered}

Claude Opus 5.5 (Anthropic), Claude Sonnet 5.5 (Anthropic) and Claude Fable 5.2 (Anthropic) were used in November and December 2026, under the author's direction, for derivations, checks of the proofs, literature search and drafting.

# References {#sec.refs .unnumbered}

[RS72] M. Reed and B. Simon, *Methods of Modern Mathematical Physics, Vol. I: Functional Analysis*, Academic Press, New York, 1972.

[RS75] M. Reed and B. Simon, *Methods of Modern Mathematical Physics, Vol. II: Fourier Analysis, Self-Adjointness*, Academic Press, New York, 1975.

[Ne59] E. Nelson, "Analytic vectors", *Ann. of Math.* **70** (1959), 572-615, doi:10.2307/1970331.

[GT12] R. Garg and S. Thangavelu, "On the structure of analytic vectors for the Schrödinger representation", *Monatsh. Math.* **167** (2012), 61-80, doi:10.1007/s00605-011-0286-4, arXiv:1006.3265.

[MSV11] M. N. Mnatsakanova, S. G. Salynskiy and Yu. S. Vernov, "Analytical vectors and a new criterion of regularity for representation of canonical commutation relations algebra", arXiv:1102.2417, PoS QFTHEP2010:047 (2011).

[Ze15] C. Zellner, "Complex semigroups for oscillator groups", arXiv:1506.06240, 2015.

[Per26a] M. Perreault, "A one-mode quantization of the clock bound on a null cone, and its sensitivity to operator ordering", Zenodo, 2026, doi:10.5281/zenodo.24575468 (concept DOI, all versions).

# Version history {#sec.hist .unnumbered}

**Version 1.1 (20 December 2026).** Standardized the Page-1 author/ORCID line, Keywords, and Version/DOI metadata; added a Pandoc table caption and a Concluding remarks section clarifying the companion preprint origin [Per26a], the distinction between standard methods and the Theorem 12 transport estimate, the singularity-cancellation scope of Lemma 16 and Proposition 17, and the boundary between the Lean 4 formalization and the paper proofs; normalized Reference title quoting and the Use of AI line; removed a bare external repository path in Prior work; and rebuilt the PDF. No mathematical statement, proof, constant, or Lean file changes.

**Version 1.0.3 (5 December 2026).** Names and the Use of AI statement only. In `paper.md` the section anchors and the identifier lines in the source comments have neutral names; neither shows in the PDF. The two scripts in `code/` have new file names, and their code is unchanged: the script that writes `evidence/round5-checks.json` is now `code/constants_certificate.py`, and the script that prints `evidence/constants-crosscheck.txt` is now `code/constants_crosscheck.py`. The Use of AI statement now names the models and both months. No result changes: every statement, proof and constant is unchanged from version 1.0.2.

**Version 1.0.2 (2 December 2026).** Versions 1.0 and 1.0.1 said, in Code and data and in the archive README, that the outputs of the scripts are in `evidence/` of the archive. The archive did not contain `evidence/`, so that statement was false for those versions, and it is withdrawn for them. From version 1.0.2 the statement holds: the archive contains `evidence/`, with the outputs of the two certificate scripts and the files and logs of the Lean comparator check. Host names are removed from the logs. Version 1.0.2 also names these files in Code and data, credits the earlier study that posed the no-smoothing question and singled out the widths with $\pi\delta^2/2$ a positive integer, the smallest being $\delta_1=\sqrt{2/\pi}$ [Per26a], and puts the concept DOI in the archive README. No result changes: no theorem, lemma, proposition or corollary differs from version 1.0.1 except in notation, and no constant in a statement differs. The notation changes avoid clashes with the radius $R$, with $N(Y,y)$ and with $h=V\psi_0$: $N$ is renamed $H_{\mathrm{osc}}$ and $h_k$ is renamed $\phi_k$ in the statement and proof of Lemma 0, and $R$ is renamed $\Lambda$ in the proof of Proposition 6(c) and $\rho_1$ in the proof of Theorem 12. Otherwise the text differs only in the additions named above, in wording, and in one bound of the proof of Proposition 6(c): version 1.0.1 bounded the vertical sides by $e^{-(R-a)^2/2+t^2/2+tR+C}$, which fails on the side $x=-R$ when $a<0$, where the Gaussian factor is $e^{-(R+a)^2/2}$; the bound is now written out as $e^{-(\Lambda-|a|)^2/2+t\Lambda+t^2+|b|t+C_1(t)}$, and the conclusion is unchanged. The proof of Theorem 15 now prints its part labels as written; the PDF of version 1.0.1 numbered them as a list, so they read (c), (d), (e) and (f) where the source says (a), (b), (a) and (d).

**Version 1.0.1 (30 November 2026).** The DOI is added. No other change.

**Version 1.0 (30 November 2026).** First public version.
