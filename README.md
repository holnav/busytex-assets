# busytex-assets

LaTeX ⇄ Typst 변환기의 **LaTeX PDF 미리보기**에 쓰는 BusyTeX 엔진 파일을 제공하는 저장소입니다.

큰 엔진 파일(최대 93MB)은 이 저장소에 넣지 않습니다. 대신 GitHub Actions가 배포할 때마다 TeXlyre 공식 릴리스를 내려받고, SHA-256으로 원본인지 확인한 뒤 **수정 없이** GitHub Pages에 올립니다(`setup.sh`, `.github/workflows/deploy.yml`).
그래서 저장소에는 작은 텍스트 파일만 있고, 모든 작업을 GitHub 웹페이지에서 할 수 있습니다.


## 라이선스

배포되는 BusyTeX 파일은 **GNU AGPL-3.0**([LICENSE](LICENSE))을 따릅니다. 구성 요소별 라이선스와 대응 소스 위치는 [NOTICE.md](NOTICE.md)에 있습니다.
엔진 파일을 수정하지 마세요. 수정하면 수정한 소스를 함께 공개해야 하는 의무가 생깁니다.
