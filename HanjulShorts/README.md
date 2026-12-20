# 한줄쇼츠

대본을 붙여 넣으면 **내 컴퓨터의 ComfyUI**가 목소리·그림·영상·자막을 만들어 세로 정보 쇼츠(1080x1920)로 완성하는 프로그램입니다. 생성 비용은 0원이고, 거슬리는 컷만 한국어로 말해서 다시 만듭니다.

**[한줄쇼츠 ZIP 다운로드 · v1.0.0](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/download/hanjul-shorts-v1.0.0/2BZ-HanjulShorts-v1.0.0.zip)**

## 쓰는 법

1. ZIP을 받아 **전체 압축 해제**합니다.
2. LM Studio와 ComfyUI를 켭니다.
3. `시작.bat`을 더블클릭합니다. 처음 한 번은 필요한 파일을 받느라 몇 분 걸리고(검은 창에 받는 글자가 올라감), 다 받으면 브라우저가 저절로 열립니다.
4. 오른쪽 위 **설치 점검**을 누르면 빠진 모델과 넣을 폴더를 알려 줍니다.
5. 첫 화면에 대본을 붙여 넣고 **만들기**. 모양이 중요한 물건은 사진을 한 장 넣습니다.
6. 목소리·그림이 나오면 쇼츠 화면에서 컷을 보고 고친 뒤 **영상 만들기**.

자세한 안내는 ZIP 안 `README.md`에 있습니다. 검은 창은 닫지 마세요.

## 준비물 (설치 영상)

| 준비물 | 영상 |
|---|---|
| ComfyUI | https://youtu.be/h1S28xZfV8M |
| 커스텀 노드 설치 | https://youtu.be/_g-1D5yoeA4 |
| LM Studio | https://youtu.be/bgQDkA8-a4s |
| VoxCPM2 | https://youtu.be/cSQUEtF71xg |
| H3 사용 승인 신청 | https://youtube.com/shorts/LK4UPNXgWTI |
| H3 Image 사용 승인 신청 | https://youtube.com/shorts/R6kqymDLmyc |

- 파이썬은 따로 깔지 않아도 됩니다. ComfyUI 데스크톱 안의 파이썬을 찾아 쓰고, 꾸러미는 한줄쇼츠 폴더의 `.venv`에만 받습니다.
- 꼭 필요한 커스텀 노드는 VoxCPM2 노드 하나입니다. [Spark-H3](https://github.com/zechengtang/Spark-H3/releases)는 선택(영상 계산을 줄여 줌)입니다.

## 확인한 환경

- Windows 11, RTX 3090 24GB, ComfyUI 데스크톱 0.46, LM Studio
- 21컷 붕어빵 편: 대본을 넣고 첫 완성본까지 약 1시간 26분(영상이 48분, Spark-H3를 켜면 31분)
- 24GB보다 작은 카드로는 끝까지 만들어 보지 않았습니다.

## 알아 둘 것

- 이 프로그램은 대본 내용이 맞는지 검사하지 않습니다. 숫자와 이름은 올리는 사람이 출처를 열어 확인하세요.
- 목소리·그림·영상 단계는 ComfyUI 워크플로 세 개입니다. 컴피 왼쪽 워크플로 목록의 `한줄쇼츠` 폴더에서 열어 고치고 저장하면 다음 만들기부터 그대로 씁니다.
- 내 목소리 파일(`my` 폴더)과 설정(`my.json`)은 남에게 줄 때 빼세요.
- MiniMax H3 모델은 MiniMax의 사용 승인을 받아야 쓸 수 있습니다. 폰트는 Noto Sans KR(SIL OFL, ZIP 안 고지).

[너무바쁜베짱이](https://www.youtube.com/@toobusyAI)
