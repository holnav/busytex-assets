# busytex-assets

LaTeX ⇄ Typst 변환기의 **LaTeX PDF 미리보기**에 쓰는 BusyTeX 엔진 파일을 제공하는 저장소입니다.

큰 엔진 파일(최대 93MB)은 이 저장소에 넣지 않습니다. 대신 GitHub Actions가 배포할 때마다 TeXlyre 공식 릴리스를 내려받고, SHA-256으로 원본인지 확인한 뒤 **수정 없이** GitHub Pages에 올립니다(`setup.sh`, `.github/workflows/deploy.yml`).
그래서 저장소에는 작은 텍스트 파일만 있고, 모든 작업을 GitHub 웹페이지에서 할 수 있습니다.

## 처음 설정하기 (웹페이지만 사용)

1. **원본 소스 포크** — AGPL-3.0 대응 소스를 계속 제공하기 위한 단계입니다.
   <https://github.com/TeXlyre/texlyre-busytex> 와 <https://github.com/TeXlyre/texlyre-busytex-build> 에서 각각 **Fork**를 누릅니다.
2. **저장소 만들기** — <https://github.com/new> 에서 이름 `busytex-assets`, **Public**으로 만듭니다.
3. **파일 올리기** — 새 저장소의 **uploading an existing file**을 누르고 `LICENSE`, `NOTICE.md`, `README.md`, `index.html`, `setup.sh`를 끌어다 놓은 뒤 **Commit changes**를 누릅니다.
4. **배포 작업 만들기** — **Add file → Create new file**을 누르고, 파일 이름에 `.github/workflows/deploy.yml`을 입력한 뒤 이 폴더의 같은 파일 내용을 붙여 넣고 커밋합니다.
5. **Pages 켜기** — **Settings → Pages**에서 *Source*를 **GitHub Actions**로 고릅니다.
6. **배포 실행** — **Actions** 탭 → **Deploy BusyTeX assets** → **Run workflow**를 누릅니다. 3~5분 뒤 초록색 체크가 뜨면 끝입니다.
7. **포크 주소 적기** — `NOTICE.md`를 열고 연필 아이콘(편집)을 눌러 "[여기에 포크한 저장소 주소를 적으세요]"를 1번에서 만든 포크 주소로 바꾼 뒤 커밋합니다. 커밋하면 자동으로 다시 배포됩니다.

`https://<사용자이름>.github.io/busytex-assets/` 에 고지 페이지가 보이고, `https://<사용자이름>.github.io/busytex-assets/busytex/VERSION.json` 이 열리면 정상입니다.

변환기와 이 저장소가 같은 `<사용자이름>.github.io` 아래에 있으면, 변환기는 따로 설정할 것 없이 `/busytex-assets/busytex/`에서 엔진을 불러옵니다.
저장소 이름을 바꾸거나 변환기에 사용자 도메인을 쓰면 변환기의 `src/config.js`에서 `BUSYTEX_BASE`를 바꿔 주세요.

## 버전 올리기

1. TeXlyre 릴리스 페이지(<https://github.com/TeXlyre/texlyre-busytex/releases>)에서 새 `assets-v…` 릴리스의 `busytex-assets.tar.gz` 옆에 표시된 SHA-256을 확인합니다.
2. 웹에서 `setup.sh`를 편집해 `VERSION`과 `SHA256`을 바꾸고 커밋합니다. 자동으로 새 버전이 배포됩니다.
3. 변환기에서 LaTeX 미리보기가 잘 되는지 확인하고, `NOTICE.md`의 버전·체크섬·소스 링크도 새 버전에 맞게 고칩니다.

## 라이선스

배포되는 BusyTeX 파일은 **GNU AGPL-3.0**([LICENSE](LICENSE))을 따릅니다. 구성 요소별 라이선스와 대응 소스 위치는 [NOTICE.md](NOTICE.md)에 있습니다.
엔진 파일을 수정하지 마세요. 수정하면 수정한 소스를 함께 공개해야 하는 의무가 생깁니다.
