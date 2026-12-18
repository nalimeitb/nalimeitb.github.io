---
title: "예시 글: 블로그 글 쓰는 법"
description: 이 파일을 복사해서 새 글을 시작하세요.
tags: [guide]
---

이 파일은 `_drafts/` 폴더에 있어서 **사이트에 공개되지 않습니다.**
새 글은 `_posts/` 폴더에 `2026-12-20-my-first-post.md`처럼 `날짜-영문제목.md` 형식으로 만들면 됩니다.
파일 이름의 날짜가 글의 날짜가 되고, 영문 제목 부분이 주소가 됩니다.

글의 구조(제목, 굵게, 목록, 링크, 이미지)는 마크다운으로 쓰고, 수식은 Overleaf에서 쓰던 LaTeX 그대로 씁니다.

## 마크다운

**굵게**, *기울임*, [링크](https://github.com/TeamJerk5/Jerk5), `인라인 코드`.

> 인용문은 이렇게 씁니다.

- 목록 1
- 목록 2

## 수식 (LaTeX)

문장 안의 수식은 $p_\theta(x) = \int p_\theta(x \mid z)\, p(z)\, dz$ 처럼 `$...$`로 씁니다.
`\(...\)`도 됩니다.

번호가 붙는 수식은 `equation`, `align` 환경을 쓰고, `\label`로 이름을 붙이면
본문에서 Eq.~\eqref{eq:elbo} 처럼 참조할 수 있습니다.

\begin{equation}
  \log p_\theta(x) \ge \mathbb{E}_{q_\phi(z \mid x)}\left[\log p_\theta(x \mid z)\right]
  - D_{\mathrm{KL}}\left(q_\phi(z \mid x) \,\|\, p(z)\right)
  \label{eq:elbo}
\end{equation}

\begin{align}
  D_{\mathrm{KL}}(q \,\|\, p) &= \int q(z) \log \frac{q(z)}{p(z)} \, dz \nonumber \\
  &\ge 0 \label{eq:kl}
\end{align}

번호가 없는 수식은 `$$...$$` 또는 `\[...\]`로 씁니다.

$$
\mathcal{L} = \sum_{i=1}^{N} \| \hat{y}_i - y_i \|^2
$$

달러 기호 자체를 쓰려면 `\$5`처럼 백슬래시를 붙입니다.

## 코드

```python
import torch

x = torch.randn(2, 17, 3)  # (batch, joints, xyz)
print(x.shape)
```

## 이미지와 표

이미지는 `assets/posts/` 폴더에 넣고 `![설명](/assets/posts/파일이름.png)`로 불러옵니다.

![Jerk5 SMPL-X 렌더](/images/jerk5.jpg)

| 종목 | Macro-F1 |
| --- | --- |
| Snatch | $0.961$ |
| Clean & Jerk | $0.918$ |
