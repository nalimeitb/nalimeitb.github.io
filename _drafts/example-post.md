---
title: "예시 글: 블로그 글 쓰는 법"
description: 이 파일을 복사해서 새 글을 시작하세요.
tags: [guide]
---

이 파일은 `_drafts/` 폴더에 있어서 **사이트에 공개되지 않습니다.**
새 글은 `_posts/` 폴더에 `2026-12-20-my-first-post.md`처럼 `날짜-영문제목.md` 형식으로 만들면 됩니다.
파일 이름의 날짜가 글의 날짜가 되고, 영문 제목 부분이 주소가 됩니다.

## 소제목

본문은 마크다운으로 씁니다. **굵게**, *기울임*, [링크](https://github.com/TeamJerk5/Jerk5),
`인라인 코드`를 쓸 수 있습니다.

> 인용문은 이렇게 씁니다.

- 목록 1
- 목록 2

## 수식

문장 안의 수식도 달러 기호 두 개로 감쌉니다: $$p_\theta(x) = \int p_\theta(x \mid z)\, p(z)\, dz$$

한 줄을 차지하는 수식은 앞뒤에 빈 줄을 두고 씁니다.

$$
\log p_\theta(x) \ge \mathbb{E}_{q_\phi(z \mid x)}\left[\log p_\theta(x \mid z)\right] - D_{\mathrm{KL}}\left(q_\phi(z \mid x) \,\|\, p(z)\right)
$$

## 코드

```python
import torch

x = torch.randn(2, 17, 3)  # (batch, joints, xyz)
print(x.shape)
```

## 이미지

이미지는 `assets/posts/` 폴더에 넣고 이렇게 불러옵니다.

![Jerk5 SMPL-X 렌더](/images/jerk5.jpg)

| 종목 | Macro-F1 |
| --- | --- |
| Snatch | 0.961 |
| Clean & Jerk | 0.918 |
