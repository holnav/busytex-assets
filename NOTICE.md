# 고지 (NOTICE)

이 저장소는 **TeXlyre BusyTeX**가 공개한 WebAssembly 실행 파일과 TeX Live 데이터를 **수정하지 않고 그대로** 다시 배포합니다.
LaTeX ⇄ Typst 변환기의 브라우저 내 LaTeX 컴파일(PDF 미리보기)에 쓰입니다.

## 포함된 구성 요소와 라이선스

| 구성 요소 | 파일 | 라이선스 | 원본 |
|---|---|---|---|
| TeXlyre BusyTeX (WebAssembly 빌드·파이프라인) | `busytex/busytex*.js`, `busytex/busytex.wasm`, `busytex/biber*` | GNU AGPL-3.0 (전문: [LICENSE](LICENSE)) | <https://github.com/TeXlyre/texlyre-busytex>, <https://github.com/TeXlyre/texlyre-busytex-build> |
| BusyTeX (원 프로젝트) | 위 빌드의 기반 | MIT (저장소의 코드와 스크립트에만 적용) | <https://github.com/busytex/busytex> |
| TeX Live 2026 구성 요소 (TeX 엔진, LaTeX 커널·패키지, 글꼴 등) | `busytex/busytex.wasm`, `busytex/texlive-basic.*` | 구성 요소마다 다름: LPPL, GPL, OFL, GUST Font License, Knuth 라이선스 등 자유 라이선스 | <https://tug.org/texlive/>, <https://ctan.org/> |
| Biber | `busytex/biber*` | Artistic License 2.0 | <https://github.com/plk/biber> |

각 TeX Live 패키지의 라이선스는 해당 파일 머리말과 CTAN의 패키지 페이지(`https://ctan.org/pkg/<패키지 이름>`)에 적혀 있습니다.
공식 배포본의 압축 파일에는 라이선스 파일이 따로 들어 있지 않아, 주요 구성 요소의 라이선스 전문을 각 공식 소스에서 가져와 [`licenses/`](licenses/README.md)에 두었습니다.

## 대응 소스 코드 (AGPL-3.0 제6조)

이 저장소의 실행 파일은 아래 공식 배포본을 수정 없이 복사한 것입니다. 정확한 출처와 각 파일의 SHA-256은 [`busytex/VERSION.json`](busytex/VERSION.json)에 기록되어 있습니다.

- 배포본: <https://github.com/TeXlyre/texlyre-busytex/releases/tag/assets-v1.4.1> (`busytex-assets.tar.gz`, SHA-256 `4f63731fe4ec9238d877846074ab424350add6f6e956944def389e6752d2c78b`)
- 대응 소스:
  - 라이브러리: <https://github.com/TeXlyre/texlyre-busytex/tree/assets-v1.4.1> (npm `texlyre-busytex@1.4.1`)
  - WebAssembly 빌드: <https://github.com/TeXlyre/texlyre-busytex-build> 커밋 [`d45c17b`](https://github.com/TeXlyre/texlyre-busytex-build/tree/d45c17bf9e9cff60b1092024730561b51777d453) (2026년 10월 16일). 엔진은 2026년 8월 `v2026.1.0` 소스로 빌드된 것이고, `busytex_pipeline.js`만 이 커밋의 수정본입니다. 두 시점 사이에 바뀐 빌드 소스는 이 파일뿐입니다.
  - TeX Live 소스: <https://tug.org/texlive/svn/>, CTAN 미러
- 위 소스를 계속 받을 수 있도록 이 저장소 관리자가 사본(포크)을 유지합니다: <https://github.com/holnav-archive/texlyre-busytex>, <https://github.com/holnav-archive/texlyre-busytex-build>

소스를 받을 수 없게 된 경우 이 저장소의 이슈로 요청하면 제공합니다.

## 수정 여부

수정하지 않았습니다. 엔진 파일은 배포할 때마다 위 공식 배포본에서 내려받아 체크섬을 확인한 뒤 그대로 올립니다. 이 저장소가 직접 작성한 파일은 `README.md`, `NOTICE.md`, `index.html`, `setup.sh`, `.github/workflows/deploy.yml`, `licenses/README.md`뿐이며, 이 파일들은 BusyTeX의 일부가 아닙니다.

## 상표

TeX는 American Mathematical Society의 상표입니다. 이 저장소는 TeXlyre, BusyTeX, TeX Users Group, LaTeX Project와 관계가 없으며 이들의 보증을 받지 않았습니다.
