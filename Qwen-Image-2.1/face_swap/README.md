# Qwen-Image 2.1 얼굴 교체: 사진 한 장으로 얼굴과 머리 모양 바꾸기

영상: 너무바쁜베짱이 「ComfyUI 얼굴 교체, 사진 한 장으로」 편 (https://youtu.be/hn0wV23Wlyk).

바꿀 장면 한 장과 넣을 얼굴 한 장을 넣으면, 옷·포즈·표정·조명·배경은 두고 얼굴과 머리 모양을 바꿉니다. 지시는 한글로 미리 적혀 있습니다.

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Qwen-Image-2.1/face_swap/2BZ_Qwen21_FaceSwap.json)**

**여는 법:** 위쪽 파일 목록에서 json 이름을 누르고 오른쪽 위 다운로드 버튼(Download raw file)으로 받아 ComfyUI 화면에 끌어다 놓습니다.

- 필요: ComfyUI 0.49 이상, 커스텀 노드 없음, 모델 5개 약 16GB
- 확인한 환경 (약 100만 화소, 8스텝)
  - RTX 3090 24GB: 첫 장 26초, 그다음부터 15~18초
  - RTX 4070 Ti SUPER 16GB: 첫 장 47.5초, 그다음부터 약 20초

## 모델 (5개, 약 16GB)

데스크톱 앱이면 파일을 연 뒤 **자세히 보기 → 모두 다운로드**를 누르세요. 폴더까지 맞춰서 받아집니다. 브라우저로 쓰면 아래 표에서 받아 `ComfyUI/models/` 안의 폴더에 직접 넣습니다.

| 파일 | 폴더 | 크기 |
|---|---|---|
| [qwen_image_2.1_turbo_int8_convrot](https://huggingface.co/Comfy-Org/Qwen-Image-2.1/resolve/main/diffusion_models/qwen_image_2.1_turbo_int8_convrot.safetensors) | diffusion_models | 6.8GB |
| [qwen3vl_8b_int8_convrot](https://huggingface.co/Comfy-Org/Qwen-Image-2.1/resolve/main/text_encoders/qwen3vl_8b_int8_convrot.safetensors) | text_encoders | 8.7GB |
| [qwen_image_2.1_vae_bf16](https://huggingface.co/Comfy-Org/Qwen-Image-2.1/resolve/main/vae/qwen_image_2.1_vae_bf16.safetensors) | vae | 0.6GB |
| [Q2.1_Quality_lora](https://huggingface.co/Mayradai/Qwen2.1_quality_lora/resolve/main/Q2.1_Quality_lora.safetensors) | loras | 0.1GB |
| [Q2.1_id_lora](https://huggingface.co/Mayradai/Qwen2.1_quality_lora/resolve/main/Q2.1_id_lora.safetensors) | loras | 0.06GB |

## 쓰는 순서

1. **1번 사진**에 바꿀 장면, **2번 사진**에 넣을 얼굴(정면, 얼굴 크게)을 넣습니다. 순서를 뒤집으면 안 됩니다.
2. 머리 모양까지 바꾸려면 스위치를 켜 두고, 원래 머리를 남기려면 끕니다.
3. 실행합니다. 마음에 안 들면 시드 숫자를 바꿔 몇 장 더 뽑습니다.

- 여자 사진이면 글의 '남자'를 '여자'로 바꿉니다.
- 두 사람 사진이면 첫 문장 뒤에 `여자는 그대로 둬.`처럼 남길 사람을 한 줄 더 적습니다.
- '표정'이라는 말은 지우지 마세요. LoRA가 이 말을 넣어 학습됐습니다.
- `samples/`의 사진 두 장으로 먼저 시험해 볼 수 있습니다. 둘 다 AI로 만든 가상 인물이고, `result_example.png`는 처음 설정 그대로(시드 1) 나온 결과입니다.

## 잘 안 되는 것

- 눈을 감고 웃는 얼굴은 눈이 떠질 수 있습니다.
- 어두운 옆얼굴은 머리가 회색으로 뜰 수 있습니다. 스위치를 끄고 얼굴만 바꾸는 쪽이 안전했습니다.

## 라이선스

- 모델과 LoRA 두 개는 **[Qwen Research License](https://huggingface.co/Qwen/Qwen-Image-2.1/blob/main/LICENSE)**(연구·평가용)입니다. 상업용으로 쓰려면 Qwen에 별도 허락을 받아야 합니다.
- 생성한 그림은 Qwen 공식 개발자 계정이 2026-09-21에 라이선스 대상(Materials)이 아니며 권리는 사용자에게 있다고 [밝혔습니다](https://x.com/QwenDevs/status/2101917379785838660)([관련 토론](https://huggingface.co/Qwen/Qwen-Image-2.1/discussions/40)). 라이선스 본문에는 출력물 조항이 따로 없습니다. (2027-01-02 확인)
- LoRA 제작: [Mayradai](https://huggingface.co/Mayradai/Qwen2.1_quality_lora)
- 본인 얼굴이나 허락받은 얼굴로만 쓰세요.
