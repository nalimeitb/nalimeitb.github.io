# nalimeitb.github.io

SeungBeom Han(한승범)의 개인 홈페이지와 블로그입니다. https://nalimeitb.github.io

## 구조

```
index.html          홈페이지 (순수 HTML: Jekyll이 손대지 않고 그대로 복사함)
style.css           홈페이지와 블로그가 함께 쓰는 스타일
images/             프로필 사진, 논문·프로젝트 썸네일 (4:3, 480×360 권장)
blog/index.html     블로그 글 목록 (Blog 탭)
_posts/             공개되는 블로그 글
_drafts/            공개되지 않는 초안 (example-post.md에 작성 예시가 있음)
_layouts/           블로그 페이지 틀 (default, post)
assets/posts/       블로그 글에 넣을 이미지
_config.yml         Jekyll 설정
_plugins/           LaTeX 수식 처리 (latex_math.rb)
.github/workflows/  빌드·배포 (pages.yml)
Gemfile             빌드에 쓰는 Ruby 패키지
```

## 블로그 글 쓰기

### 방법 1: github.com에서 바로 쓰기 (가장 간단)

1. https://github.com/nalimeitb/nalimeitb.github.io 에서 `_posts` 폴더로 들어갑니다.
2. **Add file → Create new file**을 누르고, 파일 이름을 `2026-12-20-smpl-review.md`처럼 `날짜-영문-제목.md`로 적습니다.
3. 맨 위에 아래처럼 제목을 적고, 그 아래에 본문을 씁니다.

   ```markdown
   ---
   title: "SMPL 논문 리뷰"
   description: 목록에 보일 한 줄 설명 (생략 가능)
   tags: [paper, 3d-human]
   ---

   본문...
   ```

4. **Commit changes**를 누르면 1~2분 뒤 Blog 탭에 나타납니다.

이미지는 `assets/posts` 폴더에서 **Add file → Upload files**로 올립니다. 휴대폰 브라우저에서도 됩니다.

### 방법 2: 내 컴퓨터에서 쓰고 push

```bash
cd C:\Users\nthin\Desktop\SMU\nalimeitb.github.io
git pull
# _posts/2026-12-20-smpl-review.md 작성 (VS Code 등)
git add _posts assets
git commit -m "Add post: SMPL review"
git push
```

### 진행 상황 확인

push하면 저장소의 **Actions** 탭에서 빌드가 돌고, 초록색 체크가 뜨면 사이트에 반영된 것입니다.
빨간 X가 뜨면 글에 문제가 있어 사이트가 바뀌지 않은 것이니, 실패한 기록을 열어 오류 내용을 보면 됩니다.

### 쓰는 법

- **구조:** 제목(`##`), 굵게, 목록, 링크, 이미지, 표는 마크다운으로 씁니다.
- **수식:** Overleaf에서 쓰던 LaTeX 그대로 씁니다.
  - 문장 안: `$...$` 또는 `\(...\)`
  - 번호 없는 수식: `$$...$$` 또는 `\[...\]`
  - 번호 붙는 수식: `\begin{equation}`, `align`, `gather`, `multline` (와 `*` 버전)
  - 참조: 수식 안에 `\label{eq:elbo}`, 본문에 `Eq.~\eqref{eq:elbo}` 또는 `\ref{eq:elbo}`
  - `align`에서 특정 줄 번호를 빼려면 `\nonumber`
  - 달러 기호 자체는 `\$`
- **코드:** ```` ```python ```` 처럼 언어 이름을 붙이면 색이 입혀집니다. 코드 안의 `$`는 수식으로 바뀌지 않습니다.
- **초안:** `_drafts/`에 두면 공개되지 않습니다. 날짜를 붙여 `_posts/`로 옮기면 공개됩니다. 작성 예시는 `_drafts/example-post.md`.

LaTeX 문서 명령(`\section`, `\textbf`, `\cite`, `\begin{figure}`)은 지원하지 않습니다. 그런 구조는 마크다운으로 쓰면 됩니다.

## 홈페이지 수정

- **News:** `index.html`에서 `id="news"` 아래 목록 맨 위에 `<li>`를 추가합니다.
- **논문·프로젝트:** 기존 `<div class="entry">` 블록을 복사해서 고칩니다.
- **CV:** `files/SeungBeom_Han_CV.pdf`를 같은 이름의 새 파일로 덮어쓰면 됩니다.
- 고친 뒤 footer의 "Last updated" 날짜를 바꿔 주세요.

## 빌드와 배포

`main`에 push하면 `.github/workflows/pages.yml`이 Jekyll로 사이트를 만들어 GitHub Pages에 올립니다.
다른 브랜치에 push하면 빌드만 하고 올리지는 않습니다. 글을 공개하기 전에 오류가 없는지 확인할 때 쓸 수 있습니다.
`_plugins/latex_math.rb`가 글 속 LaTeX 수식을 마크다운으로부터 보호하고, 화면에서는 MathJax가 그립니다.

## 로컬 미리보기

홈페이지는 `index.html`을 브라우저로 열면 바로 보입니다.
블로그까지 로컬에서 보려면 Ruby가 필요합니다(`bundle install` 후 `bundle exec jekyll serve`). 없으면 push한 뒤 사이트에서 확인하면 됩니다.
