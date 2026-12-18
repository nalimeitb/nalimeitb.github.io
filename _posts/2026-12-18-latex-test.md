---
title: "LaTeX test"
tags: [test]
---

인라인 수식: $p_\theta(x) = \int p_\theta(x \mid z)\, p(z)\, dz$, 집합 $\{x \mid x > 0\}$,
노름 $\|x\|_2$, 별표 $a*b*c$, 밑줄 $x_i + y_j$ 그리고 \(\alpha_1\).

The ELBO is given in Eq.~\eqref{eq:elbo}, and \ref{eq:kl} is its KL term.

\begin{equation}
  \log p_\theta(x) \ge \mathbb{E}_{q_\phi(z \mid x)}\left[\log p_\theta(x \mid z)\right]
  - D_{\mathrm{KL}}\left(q_\phi(z \mid x) \,\|\, p(z)\right)
  \label{eq:elbo}
\end{equation}

\begin{align}
  D_{\mathrm{KL}}(q \,\|\, p) &= \int q(z) \log \frac{q(z)}{p(z)} \, dz \label{eq:kl} \\
  &\ge 0
\end{align}

$$
\mathcal{L} = \sum_{i=1}^{N} \| \hat{y}_i - y_i \|^2
$$

\[ R = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix} \]

Price: \$5 and \$10, not math.

```python
cost = "$HOME"  # $not_math$
```

Inline code `$x_i$` stays code.

| Term | Formula |
| --- | --- |
| L1 | $\|x\|_1 = \sum_i |x_i|$ |
| ReLU | $\max(0, x)$ |
