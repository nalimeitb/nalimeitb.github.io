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
```

## 블로그 글 쓰기

1. `_posts/` 폴더에 `YYYY-MM-DD-영문-제목.md` 파일을 만듭니다. 예: `_posts/2026-12-20-smpl-review.md`
2. 파일 맨 위에 제목을 적고, 그 아래에 마크다운으로 본문을 씁니다.

   ```markdown
   ---
   title: "SMPL 논문 리뷰"
   description: 목록에 보일 한 줄 설명 (생략 가능)
   tags: [paper, 3d-human]
   ---

   본문...
   ```

3. 커밋하고 push하면 1~2분 뒤 Blog 탭에 나타납니다.

github.com 저장소 화면에서 `_posts` 폴더 → **Add file → Create new file**로 바로 써도 됩니다. 컴퓨터 없이 휴대폰에서도 됩니다.

- **수식:** 문장 안이든 한 줄짜리든 `$$ ... $$`로 씁니다. 한 줄짜리는 앞뒤에 빈 줄을 둡니다.
- **코드:** ```` ```python ```` 처럼 언어 이름을 붙이면 색이 입혀집니다.
- **이미지:** `assets/posts/` 아래에 넣고 `![설명](/assets/posts/파일이름.png)`로 불러옵니다.
- **초안:** `_drafts/`에 두면 공개되지 않습니다. 날짜를 붙여 `_posts/`로 옮기면 공개됩니다.

## 홈페이지 수정

- **News:** `index.html`에서 `id="news"` 아래 목록 맨 위에 `<li>`를 추가합니다.
- **논문·프로젝트:** 기존 `<div class="entry">` 블록을 복사해서 고칩니다.
- **CV:** `files/SeungBeom_Han_CV.pdf`로 넣은 뒤, 상단 링크 줄(`class="links"`)에 `<a href="files/SeungBeom_Han_CV.pdf">CV</a>`를 추가합니다.
- 고친 뒤 footer의 "Last updated" 날짜를 바꿔 주세요.

## 로컬 미리보기

홈페이지는 `index.html`을 브라우저로 열면 바로 보입니다. 블로그는 Jekyll이 만들어야 해서, 로컬에서 보려면 Ruby와 Jekyll이 필요합니다(`bundle exec jekyll serve`). 아니면 push한 뒤 사이트에서 확인하면 됩니다.
