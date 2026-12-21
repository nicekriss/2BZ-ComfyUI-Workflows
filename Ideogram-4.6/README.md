# Ideogram 4.6 · FLUX 3 Klein — BBox로 자리 지정 + Snapback 이어 고치기

영상: 너무바쁜베짱이 「ComfyUI Ideogram 4.6 BBox」 편. 네 워크플로 모두 **ComfyUI 0.48.0 이상 기본 노드만** 씁니다(커스텀 노드 설치 없음).

| 파일 | 하는 일 |
|---|---|
| [2BZ_Ideogram46_BBox_Face.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ideogram-4.6/2BZ_Ideogram46_BBox_Face.json) | Ideogram 4.6 · 얼굴 사진 + BBox로 사람·물건·글자 자리 지정 |
| [2BZ_FLUX3_Klein_BBox.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ideogram-4.6/2BZ_FLUX3_Klein_BBox.json) | FLUX 3 Klein · 같은 BBox 노드로 자리 지정 |
| [2BZ_FLUX3_Klein_Edit_Snapback.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ideogram-4.6/2BZ_FLUX3_Klein_Edit_Snapback.json) | Klein 편집 + Snapback(안 고친 곳은 원본 그대로) |
| [2BZ_QwenImage21_Edit_Snapback.json](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ideogram-4.6/2BZ_QwenImage21_Edit_Snapback.json) | Qwen-Image 2.1 편집 + Snapback |

**여는 법:** 이 페이지 위쪽 파일 목록에서 파일 이름을 누르고, 오른쪽 위 다운로드 버튼(Download raw file)으로 json을 받습니다. 받은 파일을 ComfyUI 화면에 끌어다 놓으면 열립니다. 표의 링크는 json 원본 주소라 브라우저에서는 글자로 열리니, 그때는 `Ctrl+S`로 저장하면 됩니다. 모델 링크와 받을 폴더는 워크플로 안 `⓪ 먼저 읽기` 메모에도 있습니다.

**쓰던 워크플로에 사진만 넣고 싶으면:** `ReferenceMultiLatent`(기본 노드) 하나를 프롬프트 노드와 가이더 사이에 끼우고, `vae`와 사진(`image0`)만 연결하면 됩니다.

**모델 받기:** Ideogram 4.6과 FLUX 3 Klein 모델 페이지는 Hugging Face에서 로그인 후 약관에 동의해야 받아집니다(동의 전에는 링크가 401).

---

## Ideogram 4.6 BBox 위치 지정 + 얼굴

말로는 안 나오는 구도를 **BBox로 자리를 정해서** 그립니다. 얼굴 사진을 넣으면 그 사람이 정한 칸에 들어갑니다. BBox는 ComfyUI 공식 `Create Bounding Boxes` 노드로 그립니다. 커스텀 노드는 필요 없습니다.

처음 열면 영상 속 **매트릭스 장면** BBox가 그려져 있습니다. 첫 번째 사진에 내 얼굴만 넣고 실행하면 같은 장면이 나옵니다.

1. **첫 번째 사진**에 등장시킬 사람 얼굴을 넣습니다. 다른 각도 사진이 있으면 두 번째 사진에 넣고 **☑ 쓰기**를 켭니다.
2. **② BBox 그리기** 노드에서 `전체 화면 편집기 열기`를 누르고, 그림 위를 드래그해 BBox를 그립니다. BBox마다 들어갈 것을 **영어로** 적습니다.
3. **②-2 장면 설명**에 장면 전체 한 줄(high_level_description)과 배경(background)을 **영어로** 적습니다.
4. **③ 결과 크기**를 BBox 노드의 가로·세로와 **같은 비율**로 맞추고 실행합니다. (기본: 둘 다 16:9)

## 꼭 지킬 것

- **설명은 영어로.** 한국어로 적으면 설명 글자가 그림 속 티셔츠나 허공에 찍히고, 얼굴이 엉뚱한 사람에게 번졌습니다. 한글은 **텍스트 BBox(텍스트 탭)의 글자 칸**에만 넣으세요.
- **살 붙이기(Magic Prompt)는 쓰지 마세요.** 컴피의 살 붙이기 노드는 BBox 좌표(bbox)를 일부러 빼고 다시 씁니다. BBox 6개를 넣었더니 0개가 남았습니다.
- 사람 BBox 설명은 "a Korean man in a long black coat"처럼 겉모습으로 적으면 첫 번째 사진 얼굴이 들어갑니다.
- **몸이 닿는 거리에 두기.** 손 BBox를 몸에서 너무 멀리 두면 팔이 떨어지거나 늘어납니다.
- 시계 바늘 각도 같은 아주 작은 부분은 BBox로도 정해지지 않았습니다.
- 위쪽 `실제로 들어간 JSON` 칸에 `"bbox"` 숫자가 보이면 BBox가 제대로 들어간 것입니다.

## 실측 · 미니PC (RTX 3090)

- 4MP(16:9) 얼굴 2장 + BBox: 65~68초
- 치어 피라미드 6명: BBox 5번 중 5번 쌓음 / 말로만 4번 중 0번
- VRAM 최고 23.7GB

## 모델 (전부 `ideogram-ai/Ideogram-4.6-dev-Comfy`, 클릭하면 바로 받아집니다)

| 파일 | 폴더 | 크기 |
|---|---|---|
| [ideogram_4.6_int8_convrot](https://huggingface.co/ideogram-ai/Ideogram-4.6-dev-Comfy/resolve/main/diffusion_models/ideogram_4.6_int8_convrot.safetensors) | diffusion_models | 9.6GB |
| [qwen3vl_8b_int8_convrot](https://huggingface.co/ideogram-ai/Ideogram-4.6-dev-Comfy/resolve/main/text_encoders/qwen3vl_8b_int8_convrot.safetensors) | text_encoders | 9.4GB |
| [flux2-vae](https://huggingface.co/ideogram-ai/Ideogram-4.6-dev-Comfy/resolve/main/vae/flux2-vae.safetensors) | vae | 0.3GB |

[모델 페이지](https://huggingface.co/ideogram-ai/Ideogram-4.6-dev-Comfy)에서 약관에 동의한 뒤 받을 수 있습니다. ComfyUI 0.48.0부터 됩니다.

**라이선스:** 비상업 라이선스지만, 최근 12개월 총매출(계열사 포함)이 100만 달러 미만이면 상업 이용 가능. 모델 자체를 API나 호스팅으로 제공하는 것은 별도 계약.

---

## FLUX 3 Klein BBox 위치 지정

공식 Klein 템플릿에 들어 있는 BBox 노드를 **실제로 연결**해 둔 판입니다. 공식 템플릿에서는 BBox 노드가 떨어져 있어서 직접 이어야 합니다. 커스텀 노드는 필요 없습니다.

처음 열면 영상 속 **크리스마스 포스터** BBox 5개(사람·제목·부제·시계·선물)가 그려져 있습니다. 그대로 실행하면 같은 배치로 나옵니다.

1. **① BBox 그리기** 노드에서 `전체 화면 편집기 열기`를 누르고 BBox를 그립니다. BBox마다 들어갈 것을 **영어로** 적습니다. 글자를 넣을 칸은 **텍스트** 탭을 누르고 글자 칸에 한글을 적습니다.
2. **② 장면 문장**에 장면 전체를 영어로 한 줄 적고, 끝에 `The scene contains <obj_1>, <obj_2> ... each placed exactly in its box.`처럼 BBox 번호를 붙입니다. BBox 수만큼 번호를 적으세요.
3. **③ 크기**를 BBox 노드 가로·세로와 **같은 비율**로 맞추고 실행합니다. (기본: 둘 다 16:9)

## 꼭 지킬 것

- **프롬프트 늘리기(switch)는 꺼 두세요.** 켜면 언어 모델이 문장을 다시 써서 BBox 번호가 빠질 수 있습니다. 이 판은 꺼진 상태로 저장했습니다.
- **설명은 영어로.** 한글은 텍스트 BBox의 글자 칸에만 넣습니다.
- Klein은 4MP에 설명을 길게 적을 때 잘 나왔습니다. 짧게 적으면 BBox 안을 대충 채웁니다.
- 아래쪽 미리보기 칸에 `<obj_1>`과 `"bbox"`가 보이면 BBox가 제대로 들어간 것입니다.

## 같은 BBox로 Ideogram 4.6도

BBox 노드 하나에 `Build JSON Prompt (Ideogram)` 노드를 하나 더 이으면 같은 BBox로 Ideogram 4.6도 그릴 수 있습니다. 같이 받은 `2BZ_Ideogram46_BBox_Face.json`이 그 판입니다.

## 실측 · 미니PC (RTX 3090)

- 4MP(16:9) 포스터 BBox 5개: 약 30초 (모델이 올라가 있을 때)

## 모델 (전부 `black-forest-labs/flux-3-image-klein-comfy`, 클릭하면 바로 받아집니다)

| 파일 | 폴더 | 크기 |
|---|---|---|
| [flux3-image-klein-int8-convrot](https://huggingface.co/black-forest-labs/flux-3-image-klein-comfy/resolve/main/diffusion_models/flux3-image-klein-int8-convrot.safetensors) | diffusion_models | 5.8GB |
| [qwen3vl_4b_int8_convrot](https://huggingface.co/black-forest-labs/flux-3-image-klein-comfy/resolve/main/text_encoders/qwen3vl_4b_int8_convrot.safetensors) | text_encoders | 4.9GB |
| [flux2-vae](https://huggingface.co/black-forest-labs/flux-3-image-klein-comfy/resolve/main/vae/flux2-vae.safetensors) | vae | 0.3GB |

프롬프트 늘리기를 켤 때만 [qwen3.5_9b_flux3_prompt_upsampler_w4a8](https://huggingface.co/black-forest-labs/flux-3-image-klein-comfy/resolve/main/text_encoders/qwen3.5_9b_flux3_prompt_upsampler_w4a8.safetensors)(6.7GB, text_encoders)가 필요합니다.

---

## Snapback 이어 고치기 (Klein · Qwen-Image 2.1)

편집 모델로 여러 번 이어 고치면 손대지 않은 곳도 조금씩 색과 결이 흐려집니다. `Ideogram 4.6 Snapback` 노드(ComfyUI 0.48부터 기본)는 고친 사진과 고치기 직전 사진을 비교해 **바뀌지 않은 곳은 원본 픽셀로 되돌립니다**. 영상에서 9번 이어 고친 뒤 손 안 댄 벽을 재 보니 원본과 차이가 0이었습니다.

- `image`에 고친 사진, `reference`에 고치기 직전 사진을 넣습니다.
- 평소엔 켜 두고, **그림 전체를 바꿀 때(배경색·화풍 전체)** 만 끕니다. 끄고 켜기는 노드 선택 후 `Ctrl+B`(`Ctrl+M`은 결과가 안 나옵니다).
- Qwen-Image 2.1판은 사이에 `Split Image with Alpha`를 둡니다.
- 예시 사진은 ComfyUI 공식 템플릿 입력 사진입니다. 링크는 워크플로 안 메모에 있습니다.

## 라이선스

- 워크플로 json: 이 저장소 LICENSE
- 모델: 각 모델 페이지 라이선스를 따릅니다. Ideogram 4.6 dev는 최근 12개월 총매출(계열사 포함) 100만 달러 미만이면 상업 이용 가능, 모델을 API·호스팅으로 제공하는 것은 별도 계약.
