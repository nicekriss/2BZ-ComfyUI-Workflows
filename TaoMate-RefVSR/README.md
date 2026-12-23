# TaoMate-RefVSR — 미니맥스 H3 영상 2K 업스케일 + 영상 속 제품 글자 복원 (한국어판)

영상: 너무바쁜베짱이 「미니맥스 H3 영상 속 제품 글자 디테일 살리기」 편 (https://youtu.be/tPkGWk1q1Nk).

480p로 뽑은 H3 영상과 제품 사진을 넣으면 2K(2560×1440)로 올리면서 라벨 글자·로고·숫자를 사진대로 되살립니다. 마음에 드는 480p 컷만 골라서 올리는 용도입니다.

| 파일 | 하는 일 |
|---|---|
| [2BZ_TaoMate-RefVSR_KR.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/TaoMate-RefVSR/2BZ_TaoMate-RefVSR_KR.json) | 480p 영상 + 제품 사진 1~2장 (+ 선택: 고화질 첫 프레임) → 2K |

**여는 법:** 위쪽 파일 목록에서 json 파일 이름을 누르고, 오른쪽 위 다운로드 버튼(Download raw file)으로 받습니다. 받은 파일을 ComfyUI 화면에 끌어다 놓으면 열립니다. 표의 링크는 json 원본 주소라 브라우저에서 글자로 열리면 `Ctrl+S`로 저장하면 됩니다.

## 1. 커스텀 노드 (1Kynx판)

[ComfyUI-TaoMate-RefVSR](https://github.com/1Kynx/ComfyUI-TaoMate-RefVSR) 페이지에서 초록 **Code** 버튼 → **Download ZIP** → 압축을 풀어 `ComfyUI/custom_nodes/` 안에 넣고 ComfyUI를 다시 켭니다.

- 매니저에서 'TaoMate'로 검색하면 나오는 비슷한 이름의 노드는 다른 판입니다(별도 파이썬 환경 필요). 이 워크플로는 1Kynx판 노드를 씁니다.
- 나머지 노드는 ComfyUI 기본 노드입니다. ComfyUI 0.46.0에서 확인했습니다.

## 2. 모델 6개 (클릭하면 바로 받아집니다)

컴피 데스크톱 앱이면 워크플로를 열었을 때 **Download all**로 자동으로 받을 수 있습니다.

| 파일 | 폴더 | 크기 |
|---|---|---|
| [minimax_h3_ref2va_pruned_int8_convrot](https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/diffusion_models/minimax_h3_ref2va_pruned_int8_convrot.safetensors) | diffusion_models | 21.0GB |
| [qwen3vl_32b_minimax_h3_nvfp4_awq](https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors) | text_encoders | 15.7GB |
| [minimax_h3_video_vae_int8_convrot](https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_video_vae_int8_convrot.safetensors) | vae | 2.8GB |
| [minimax_h3_audio_vae_fp32](https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_audio_vae_fp32.safetensors) | vae | 0.6GB |
| [TaoMate-RefVSR-upsampler](https://huggingface.co/Denoche/ComfyUI-TaoMate-RefVSR/resolve/main/TaoMate-RefVSR-upsampler.safetensors) | latent_upscale_models | 1.4GB |
| [TaoMate-RefVSR-1550-raw-PCA-r16](https://huggingface.co/Denoche/ComfyUI-TaoMate-RefVSR/resolve/main/TaoMate-RefVSR-1550-raw-PCA-r16.safetensors) | loras | 0.2GB |

## 3. 쓰는 순서

1. **① 480p 영상**에 올릴 영상(24fps)을 넣습니다. 처음 열면 예시 파일 이름(A_input.mp4, A_ref1.png …)이 빨갛게 보이는데, 내 파일로 바꾸면 됩니다.
2. **② 제품 사진**에 글자가 잘 보이는 정면 사진을 넣습니다. 옆면 사진이 있으면 두 번째 칸에. 안 쓰는 칸은 클릭하고 `Ctrl+B`(건너뛰기).
3. 프롬프트에 장면 설명과, 라벨에 적힌 글자를 따옴표 안에 그대로 적습니다. `<Picture 1>`, `<Picture 2>`는 켜 둔 사진 순서입니다.
4. **⑤ 저장**의 filename_prefix를 `폴더/파일명`으로 바꾸고 실행합니다.

## 시행착오에서 얻은 팁

- 키프레임에서 글자를 살리려고 애쓰지 말고, 업스케일 단계에서 사진으로 살립니다.
- 제품 사진은 쇼핑몰 사진보다 폰으로 직접, 정면으로 크게 찍은 게 낫습니다.
- 글자는 화면에서 클수록 정확합니다(상자가 화면 폭 1/4 이상).
- 제품을 영상에 합성해 붙이지 말고 사진을 레퍼런스로 넣습니다.
- 상자는 앞면만 말고 여러 면을 담은 제품 시트로 넣으면 모양이 덜 납작해집니다.
- 제품은 천천히, 한 동작만. 빨리 돌리면 앞뒤가 뒤집힙니다.
- 비스듬히 돌아가는 면의 글자는 아직 깨질 수 있습니다.

## 실측 (5초 클립, 480p → 2560×1440, 3배)

- RTX 3090 24GB: 7~8분, VRAM 최고 22.2GB
- RTX 4070 Ti SUPER 16GB: 약 5분, VRAM 최고 15.1GB

## 라이선스

TaoMate-RefVSR은 MiniMax H3 커뮤니티 라이선스를 따릅니다. 제작팀(TaoLiveAIGC)에 문의한 결과(2026-12-22), H3 라이선스 외에 따로 상업 이용 제한은 두지 않는다는 답을 받았습니다. 쓰기 전에 [MiniMax H3 라이선스](https://huggingface.co/MiniMaxAI/MiniMax-H3) 원문을 확인하고, 공개할 때는 AI 생성물임을 표시해 주세요.

원본: [TaoLiveAIGC/TaoMate-RefVSR](https://github.com/TaoLiveAIGC/TaoMate-RefVSR) · 노드: [1Kynx/ComfyUI-TaoMate-RefVSR](https://github.com/1Kynx/ComfyUI-TaoMate-RefVSR)
