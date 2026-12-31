# Comfy Tatami: 사진이나 글로 3D 재질 맵 5장 만들기 (한국어판)

영상: 너무바쁜베짱이 「AI 영상 배경이 자꾸 바뀌어서, 세트를 지었습니다」 편 (https://youtu.be/rUeDv4YZoEY).

사진 한 장(또는 글)에서 기본색, 노멀, 높이, 거칠기, AO 맵을 만들어 블렌더 같은 3D 프로그램에 입힙니다.

| 파일 | 하는 일 |
|---|---|
| [2BZ_Tatami_Photo_to_PBR_KR.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Tatami/2BZ_Tatami_Photo_to_PBR_KR.json) | 재질 사진 1장 → 맵 5장 |
| [2BZ_Tatami_Text_to_PBR_KR.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Tatami/2BZ_Tatami_Text_to_PBR_KR.json) | 영어 문장 → 재질 그림 → 맵 5장 |

**여는 법:** 위쪽 파일 목록에서 json 이름을 누르고 오른쪽 위 다운로드 버튼(Download raw file)으로 받아 ComfyUI 화면에 끌어다 놓습니다.

- 필요: ComfyUI 0.49 이상, 커스텀 노드 없음
- 확인한 환경: RTX 3090 24GB. 사진판 약 1분 40초(VRAM 최고 22.3~22.8GB), 글판 약 3분 15초(최고 23.9GB)

## 모델 (사진판 12개, 약 30GB)

데스크톱 앱이면 파일을 연 뒤 **자세히 보기 → 모두 다운로드**를 누르세요. 폴더까지 맞춰서 받아집니다. 브라우저로 쓰면 아래 표에서 받아 `ComfyUI/models/` 안의 폴더에 직접 넣습니다.

| 파일 | 폴더 | 크기 |
|---|---|---|
| [qwen_image_edit_2509_int8_convrot](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/diffusion_models/qwen_image_edit_2509_int8_convrot.safetensors) | diffusion_models | 20.5GB |
| [comfy_tatami_basecolor](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/loras/comfy_tatami_basecolor.safetensors) | loras | 1.7GB |
| [comfy_tatami_normal](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/loras/comfy_tatami_normal.safetensors) | loras | 1.7GB |
| [comfy_tatami_height](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/loras/comfy_tatami_height.safetensors) | loras | 1.7GB |
| [comfy_tatami_roughness](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/loras/comfy_tatami_roughness.safetensors) | loras | 1.7GB |
| [comfy_tatami_ao](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/loras/comfy_tatami_ao.safetensors) | loras | 1.7GB |
| [marigold_v2_albedo_vae](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/vae/marigold_v2_albedo_vae.safetensors) | vae | 0.25GB |
| [marigold_v2_normals_vae](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/vae/marigold_v2_normals_vae.safetensors) | vae | 0.25GB |
| [marigold_v2_depth_log_stage2_vae](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/vae/marigold_v2_depth_log_stage2_vae.safetensors) | vae | 0.25GB |
| [marigold_v2_albedo_conditioning](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/embeddings/marigold_v2_albedo_conditioning.safetensors) | embeddings | 아주 작음 |
| [marigold_v2_normals_conditioning](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/embeddings/marigold_v2_normals_conditioning.safetensors) | embeddings | 아주 작음 |
| [marigold_v2_depth_conditioning](https://huggingface.co/Comfy-Org/Comfy-Tatami/resolve/main/embeddings/marigold_v2_depth_conditioning.safetensors) | embeddings | 아주 작음 |

## 글로 만들 때 추가로 받을 모델 (3개, 약 49GB)

| 파일 | 폴더 | 크기 |
|---|---|---|
| [minimax_h3_image_pruned_int8_convrot](https://huggingface.co/Comfy-Org/MiniMax-H3-Image/resolve/main/diffusion_models/minimax_h3_image_pruned_int8_convrot.safetensors) | diffusion_models | 21.0GB |
| [qwen3vl_32b_minimax_h3_int8_convrot](https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/text_encoders/qwen3vl_32b_minimax_h3_int8_convrot.safetensors) | text_encoders | 27.1GB |
| [minimax_h3_image_vae_fp16](https://huggingface.co/Comfy-Org/MiniMax-H3-Image/resolve/main/vae/minimax_h3_image_vae_fp16.safetensors) | vae | 1.2GB |

## 블렌더에 연결하기

1. 블렌더에서 물체를 고르고 **Shading** 탭을 엽니다. 맵 PNG를 노드 화면에 끌어다 놓습니다.
2. **basecolor**: Color Space는 sRGB 그대로, Principled BSDF의 **Base Color**에 연결합니다.
3. **roughness**: Color Space를 **Non-Color**로 바꾸고 **Roughness**에 연결합니다.
4. **normal**: **Non-Color**로 바꾸고 **Normal Map** 노드를 거쳐 **Normal**에 연결합니다. 초록 채널은 뒤집지 않습니다.
5. **ao**: **Non-Color**로 바꾸고, Mix Color(Multiply, 0.5)로 basecolor에 곱해 **Base Color**에 넣습니다. 생략해도 됩니다.
6. **height**: 울퉁불퉁한 재질에만 씁니다. 매끈한 바닥에서는 자갈밭처럼 나올 수 있어서 이 영상 바닥에는 안 썼습니다.
7. 무늬 크기는 **Mapping** 노드의 Scale로 맞춥니다. 금속은 Tatami가 못 만드니 블렌더의 Metallic으로 따로 줍니다.

## 라이선스

- [Comfy Tatami](https://huggingface.co/Comfy-Org/Comfy-Tatami): Apache 2.0
- H3 Image 관련 파일(글판): MiniMax 커뮤니티 라이선스. 쓰기 전에 [원문](https://huggingface.co/MiniMaxAI/MiniMax-H3-Image/blob/main/LICENSE)을 확인하세요.
- 두 워크플로는 Comfy-Org 공식 템플릿을 바탕으로 한국어 안내를 넣은 것입니다.
