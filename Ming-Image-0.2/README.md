# Ming-Image 0.2 Design — 텍스트→이미지 (ComfyUI 기본 노드)

영상 「새 무료 이미지 모델 Ming-Image 0.2 리뷰, 한글·투명 PNG·인물 편집까지 직접 돌려봤습니다」에서 노드 하나씩 조립한 워크플로입니다.
inclusionAI의 Ming-Image 0.2 Design(6B, MIT 라이선스)을 ComfyUI 기본 노드 11개로 돌립니다. **커스텀 노드는 필요 없습니다**(ComfyUI 0.46.0에서 확인).

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ming-Image-0.2/2BZ_Ming02_T2I.json)** — 링크에서 우클릭 → 다른 이름으로 저장 후 ComfyUI 화면에 끌어다 놓으세요.

## 모델 파일 (Comfy-Org/Ming-Image)

| 넣을 폴더 | 파일 | 크기 |
|---|---|---|
| `models/diffusion_models/` | [ming_image_0.2_design_int8_convrot.safetensors](https://huggingface.co/Comfy-Org/Ming-Image/resolve/main/diffusion_models/ming_image_0.2_design_int8_convrot.safetensors) | 6.18GB |
| `models/text_encoders/` | [ming_image_0.2_ling_mini_2.0_int8_convrot.safetensors](https://huggingface.co/Comfy-Org/Ming-Image/resolve/main/text_encoders/ming_image_0.2_ling_mini_2.0_int8_convrot.safetensors) | 19.51GB |
| `models/vae/` | [ming_image_vae_bf16.safetensors](https://huggingface.co/Comfy-Org/Ming-Image/resolve/main/vae/ming_image_vae_bf16.safetensors) | 0.25GB |

## 설정

- 2048×2048, 12스텝, CFG 1(네거티브는 ConditioningZeroOut으로 비움), ModelSamplingFlux 1.15 / 0.5
- 그림 속에 넣을 글자는 프롬프트에서 따옴표로 묶어 주세요. 영어 글자는 잘 나오고, 한글은 비슷한 자모로 바뀌는 경우가 많습니다(영상 속 33문구 중 13개 정답).

## 돌려 본 환경

| GPU | 2048² 한 장 | VRAM 최고 |
|---|---|---|
| RTX 3090 24GB (eGPU 연결) | 약 35~38초 | 약 23GB |
| RTX 4070 Ti SUPER 16GB | 22초(모델이 올라간 상태) · 첫 장 73.6초 | 12.7GB · 첫 장 14.7GB |
