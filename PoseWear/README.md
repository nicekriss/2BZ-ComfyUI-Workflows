# PoseWear 설치 팩 (한국어판)

사람 사진, 옷, 포즈 세 장을 고르면 **내 컴퓨터의 ComfyUI**가 옷을 입혀 주는 웹앱 [PoseWear](https://github.com/atuizz/posewear)(MIT)를 bat 파일 하나로 설치하고 실행하게 만든 팩입니다.

**[설치 팩 ZIP 다운로드 · v1.0.0](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/download/posewear-pack-v1.0.0/2BZ-PoseWear-Pack-v1.0.0.zip)**

## 쓰는 법

1. ZIP을 내려받아 **전체 압축 해제**합니다(공간이 넉넉한 곳).
2. ComfyUI를 최신 버전으로 업데이트하고 켭니다.
3. `포즈웨어_시작.bat`을 더블클릭합니다.
   - 처음 한 번: Node.js, PoseWear 본체(v1.6.0), 모델 4개를 **없는 것만** 받습니다. 모델이 모두 없으면 약 31GB이고, 끊겨도 다시 실행하면 이어받습니다.
   - 다음부터: 바로 실행됩니다.
4. 브라우저가 열리면 오른쪽 위 설정 → ComfyUI → 연결 테스트 → 저장.
5. 옷 카드에서 가상 피팅 → 인물 사진 → 포즈 고르기 → 생성.

## 팩이 알아서 하는 것

- ComfyUI 주소 찾기(8188, 데스크톱 앱 8000). 다른 주소는 bat 맨 위에 `set POSEWEAR_LOCAL_URL=http://127.0.0.1:포트`
- Node.js: PC에 22.12 이상이 있으면 그걸 쓰고, 없으면 팩 폴더 안(`runtime`)에만 받습니다. PC에 설치하지 않습니다.
- 모델(ComfyUI 모델 폴더를 직접 확인해서 없는 것만):
  - `vae/qwen_image_vae.safetensors` 0.3GB
  - `loras/Qwen-Image-Edit-2511-Lightning-4steps-V1.0-bf16.safetensors` 0.9GB
  - `text_encoders/qwen_2.5_vl_7b_fp8_scaled.safetensors` 9.4GB
  - `diffusion_models/qwen_image_edit_2511_int8_convrot.safetensors` 20.6GB
- 4스텝 라이트닝 워크플로 연결: PoseWear는 생성을 3분(180초)까지만 기다려서, 기본 20스텝은 시간 초과로 실패합니다.
- 한국어 화면: 메뉴·카드 이름·설명을 한국어로 바꾼 파일(`ko/`)을 실행할 때마다 덮어씁니다. 카드 이름·설명은 AI 번역이라 어색한 곳이 있을 수 있습니다. 원래 언어는 오른쪽 위 언어 설정에서 고를 수 있습니다.

## 확인한 환경

- Windows 11, RTX 3090 24GB, ComfyUI 데스크톱
- 4스텝 라이트닝으로 한 장 약 47초(기본 20스텝은 약 302초라 PoseWear 제한에 걸림)

## 알아 둘 것

- 옷장·포즈 그림은 인터넷에서 불러옵니다. 오프라인에서는 라이브러리가 뜨지 않습니다.
- 생성 중 취소를 눌러도 ComfyUI 작업은 끝까지 돌아갑니다.
- 라이브러리 그림은 출처마다 사용 조건이 다릅니다. 영상·썸네일에 쓰기 전에 확인하세요.
- 쓰는 동안 검은 창은 닫지 마세요. 끄려면 그 창을 닫으면 됩니다.

## 라이선스

- PoseWear: MIT, © 2026 PoseWear contributors. `pack/ko/`의 파일은 PoseWear v1.6.0 원본을 고친 판과 번역이며, 원본 라이선스 전문은 `pack/ko/LICENSE-posewear.txt`에 있습니다.
- 모델은 팩에 들어 있지 않고 원 배포처(Hugging Face)에서 받습니다. 각 모델의 라이선스를 따릅니다.

영상: [너무바쁜베짱이](https://www.youtube.com/@toobusyAI)
