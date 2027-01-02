# 2BZ ComfyUI Workflows

너무바쁜베짱이(2BZ)가 실제 제작과 비교 테스트에 사용한 ComfyUI 워크플로우를 배포합니다.

English users: open **2BZ_FastH3_USDU_EN.json** from the ZIP, then use its clickable model-download note. [English setup guide](FastH3-USDU/START-HERE-en.md).

## Qwen-Image 2.1 얼굴 교체 — 사진 한 장으로 얼굴과 머리 모양 바꾸기

바꿀 장면과 넣을 얼굴을 한 장씩 넣으면 옷·포즈·표정·조명은 두고 얼굴과 머리 모양을 바꿉니다. 스위치를 끄면 얼굴만 바꿉니다. 지시는 한글로 적혀 있습니다.

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Qwen-Image-2.1/face_swap/2BZ_Qwen21_FaceSwap.json)** · [사용 안내 · 모델 링크](Qwen-Image-2.1/face_swap/README.md)

- 필요: ComfyUI 0.49 이상, 커스텀 노드 없음, 모델 5개 약 16GB
- 확인한 환경: RTX 3090 24GB(한 장 15~18초) · RTX 4070 Ti SUPER 16GB(약 20초)
- 모델 라이선스: Qwen Research License(연구·평가용)

## Comfy Tatami — 사진이나 글로 3D 재질 맵 5장

재질 사진 한 장이나 영어 문장을 넣으면 기본색·노멀·높이·거칠기·AO 맵을 만들어 블렌더 같은 3D 프로그램에 바로 입힐 수 있습니다.

**[사진으로 만들기 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Tatami/2BZ_Tatami_Photo_to_PBR_KR.json)** · [글로 만들기 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Tatami/2BZ_Tatami_Text_to_PBR_KR.json) · [사용 안내 · 모델 링크](Tatami/README.md)

- 필요: ComfyUI 0.49 이상, 커스텀 노드 없음, 모델 12개 약 30GB(글판은 3개 약 49GB 추가)
- 확인한 환경: RTX 3090 24GB (사진판 약 1분 40초, 글판 약 3분 15초)
- 모델 라이선스: Tatami는 Apache 2.0, 글판의 H3 Image는 MiniMax 커뮤니티 라이선스

## TaoMate-RefVSR — 미니맥스 H3 영상 2K + 영상 속 제품 글자 복원

480p로 뽑은 H3 영상과 제품 사진을 넣으면 2K로 올리면서 라벨 글자·로고·숫자를 사진대로 되살립니다(1Kynx판 노드, 2스텝).

**[TaoMate-RefVSR 워크플로 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/TaoMate-RefVSR/2BZ_TaoMate-RefVSR_KR.json)** · [사용 안내 · 모델 링크](TaoMate-RefVSR/README.md)

- 필요: ComfyUI 0.46.0 이상, 커스텀 노드 [ComfyUI-TaoMate-RefVSR (1Kynx)](https://github.com/1Kynx/ComfyUI-TaoMate-RefVSR), 모델 6개 약 42GB
- 확인한 환경: RTX 3090 24GB(5초 2K 7~8분, 22.2GB) · RTX 4070 Ti SUPER 16GB(약 5분, 15.1GB)
- 라이선스: MiniMax H3 커뮤니티 라이선스(제작팀 확인: 추가 상업 제한 없음), 공개 시 AI 생성 표시

## Ideogram 4.6 · FLUX 3 Klein — BBox로 자리 지정 + Snapback 이어 고치기

ComfyUI 기본 노드 `Create Bounding Boxes`로 사람·물건·글자가 들어갈 자리를 정해서 그립니다. Ideogram 4.6은 얼굴 사진까지 넣어 정한 칸에 그 사람을 넣고, 같은 BBox를 FLUX 3 Klein에도 씁니다. 편집을 여러 번 이어 할 때 안 고친 곳을 원본 그대로 두는 Snapback 판(Klein·Qwen-Image 2.1)도 같이 넣었습니다.

**[Ideogram 4.6 BBox + 얼굴 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ideogram-4.6/2BZ_Ideogram46_BBox_Face.json)** · [Klein BBox (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/Ideogram-4.6/2BZ_FLUX3_Klein_BBox.json) · [사용 안내 · Snapback 판](Ideogram-4.6/README.md)

- 필요: ComfyUI 0.48.0 이상, 커스텀 노드 없음, 모델은 Hugging Face 약관 동의 후 받기
- 확인한 환경: RTX 3090 24GB (Ideogram 4.6 4MP 얼굴 2장 + BBox 한 장 65~68초)
- 모델 라이선스: Ideogram 4.6 dev는 최근 12개월 매출 100만 달러 미만이면 상업 이용 가능

## 한줄쇼츠 — 대본 넣으면 정보 쇼츠 완성 (ComfyUI · H3 · VoxCPM2)

대본을 붙여 넣으면 내 ComfyUI가 목소리(VoxCPM2)·그림(H3 Image)·영상(H3)·자막을 만들어 세로 쇼츠로 완성합니다. 컷마다 무엇을 보여 줄지는 LM Studio의 로컬 언어 모델이 정하고, 거슬리는 컷은 한국어로 말해서 다시 만듭니다.

**[한줄쇼츠 ZIP 다운로드 · v1.0.0](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/download/hanjul-shorts-v1.0.0/2BZ-HanjulShorts-v1.0.0.zip)** · [사용 안내](HanjulShorts/README.md)

- 필요: Windows, ComfyUI 데스크톱, LM Studio, VoxCPM2 노드, MiniMax H3·H3 Image 모델(사용 승인 필요)
- 확인한 환경: RTX 3090 24GB (21컷 첫 완성본까지 약 1시간 26분)
- 한줄쇼츠: MIT

## PoseWear 설치 팩 — 사진·옷·포즈 골라 입히기 (한국어판)

사람 사진, 옷, 포즈를 고르면 내 ComfyUI(Qwen Image Edit 2511)가 옷을 입혀 주는 웹앱 PoseWear를 bat 하나로 설치·실행합니다. Node.js·본체·모델 4개를 없는 것만 받고, 3분 제한에 맞춘 4스텝 라이트닝 워크플로와 한국어 화면을 넣었습니다.

**[설치 팩 ZIP 다운로드 · v1.0.0](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/download/posewear-pack-v1.0.0/2BZ-PoseWear-Pack-v1.0.0.zip)** · [사용 안내](PoseWear/README.md)

- 필요: Windows, 켜져 있는 ComfyUI(최신), 모델 약 31GB(이미 있으면 건너뜀)
- 확인한 환경: RTX 3090 24GB (한 장 약 47초)
- PoseWear: MIT. 라이브러리 그림은 출처마다 사용 조건이 다릅니다

## MiniMax H3 로컬 2K 리파이너 (Deno 8+2)

H3 레퍼런스→영상에 NVIDIA Open-H3 2K 리파이너(Kijai 경량 LoRA)를 붙인 로컬 생성. Deno님이 공개한 8+2 방식(초안 8스텝 → 잠재 ×2 → 마지막 2스텝 리파인)에 한국어 프롬프트 번역·해상도 선택·초 단위 길이·메모리 절약 노드를 더했습니다.

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/H3-2K-Refiner/2BZ_H3_2K_Refiner_Deno8plus2.json)** · [사용 안내](H3-2K-Refiner/README.md)

- **요구사양: 2K는 24GB 이상.** RTX 3090에서 2K 5초 성공(8분 40초)·2K 10초 실패, FHD는 메모리 절약 노드로 15초까지(16분 42초)
- 필요: ComfyUI 0.42.0 이상, 커스텀 노드 5개, 모델 9개(약 66GB) — 링크·폴더는 워크플로 안 메모에

## MOSS-Image 텍스트 → 이미지 + 박스 레이아웃 (코어 노드판)

푸단대 OpenMOSS 팀의 5B 이미지 모델. 프롬프트만으로, 또는 캔버스에 박스를 그려 글자·물체 자리를 지정해 생성합니다. 한글 메뉴판·간판처럼 글자가 들어간 이미지가 강점입니다. 한글 프롬프트·박스 설명은 자동 번역, 하이레즈 픽스·8스텝 가속 스위치 포함.

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/MOSS-Image/2BZ_MOSS_01_T2I_Layout.json)** · [사용 안내](MOSS-Image/README.md)

- 필요: ComfyUI 0.42.0 이상, 커스텀 노드 없음. 모델 4개(약 14GB) 링크는 워크플로 안 메모에
- 확인한 환경: RTX 3090 24GB (1MP 약 20초, 8스텝 가속 8~11초)
- 모델: Apache-2.0

## LTX2 시작 → 끝 프레임 (코어 노드판)

1월 영상 「Frame to Last Frame (PainterLTXv2)」의 PainterLTXv2 노드가 ComfyUI 2026-04 업데이트 이후 VAE 에러를 내서, 같은 2단계 흐름(시작·끝 프레임 → 768×512 → 잠재 2배 업스케일 → 소리 포함 mp4)을 **커스텀 노드 없이 코어 노드만**으로 다시 짰습니다.

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/LTX2-F2LF/2BZ_LTX2_F2LF_core.json)** · [사용 안내](LTX2-F2LF/README.md)

- 필요: ComfyUI 0.41.0 이상(0.42.1 확인), 커스텀 노드 없음. 모델 링크·폴더는 워크플로 안 메모에
- 확인한 환경: RTX 3090 24GB (121프레임 154초, VRAM 최고 22.8GB)
- 모델: LTX-2 Community License (연매출 1천만 달러 미만 상업 이용 무료)
## MiniMax H3 RefMod — 참조 만들기 · 영상 생성

사진·영상과 목소리를 각각 재사용할 RefMod로 저장하고, 한국어 프롬프트를 Gemma 4로 번역해 H3 영상을 생성합니다. 제작 JSON에 오디오 생성 그룹과 사용법을 추가했습니다(2026-10-07). 모델 다운로드 링크와 VRAM 조절 안내를 워크플로우에 포함했습니다.

**[RefMod 제작 JSON](H3-RefMod/2BZ_H3_RefMod_01_Create.json)** · **[영상 생성 JSON](H3-RefMod/2BZ_H3_RefMod_02_Video_Gemma4.json)** · [설치·사용 안내](H3-RefMod/README.md)

## 2BZ 오디오 커터 — 음악 자르기 / 뮤비 장면 준비

**[Windows ZIP 다운로드 · v0.6](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/download/audio-cutter-v0.6.0/2BZ-Audio-Cutter-v0.6.0-Windows-x64.zip)** · [사용 안내](Audio-Cutter/README.md)

노래를 몇 초씩 나누거나 원하는 구간만 MP3로 저장합니다. 처음에는 음악 자르기만 표시하고, **뮤비 프로젝트**를 선택하면 구간별 이미지·키프레임·프롬프트·결과 영상을 함께 관리합니다. Windows 단독 프로그램이며 ComfyUI가 필요하지 않습니다.

## LTX 2.5 IC-LoRA — 물 · 밤 · 사람 지우기

찍어둔 영상에 사람·카메라·배경은 그대로 두고 효과만 입힙니다. 한 워크플로에 물 채우기 / 낮→밤 / 사람 지우기 3종, 스위치 딸깍으로 전환. 세로·가로 영상 자동, 한 줄 한국어 요청을 AI가 영어 프롬프트로 써줍니다.

**[워크플로 다운로드 (JSON)](https://raw.githubusercontent.com/nicekriss/2BZ-ComfyUI-Workflows/main/LTX2.5-ICLoRA/2BZ_LTX25_ICLoRA_3FX_Water_Night_CleanPlate.json)** · [사용 안내](LTX2.5-ICLoRA/README.md)

- 필요: ComfyUI 0.37.0 이상 + `ComfyUI-LTXVideo` · `ComfyUI-VideoHelperSuite` · `rgthree-comfy`
- 확인한 환경: RTX 3090 24GB, RTX 4070 Ti SUPER 16GB (FHD 121프레임 436초, 시스템 RAM 32GB 중 30.2GB 사용)
- 모델: LTX-2.x Community License (연매출 1천만 달러 미만 상업 이용 무료)

## Qwen-Image 2.1

Qwen-Image 2.1 리뷰에서 쓴 워크플로 3종입니다. 커스텀 노드 없이 ComfyUI 0.37.0 이상 코어만으로 돌아갑니다. 모델 다운로드 링크와 저장 경로가 워크플로 안 메모에 들어 있습니다.

[Qwen-Image-2.1 폴더](Qwen-Image-2.1/) · [사용 안내](Qwen-Image-2.1/README.md) · [테스트 기록](Qwen-Image-2.1/TEST-RECORD-ko.md)

- 01 T2I: 텍스트 → 이미지, 1MP·2K 네이티브·투명 PNG
- 02 Image Edit: 이미지 편집, 레퍼런스 최대 10장
- 03 Upscale 2K: 편집 모드를 업스케일러로 써서 0.3MP → 2K
- 확인한 환경: RTX 3090 24GB, RTX 4070 Ti SUPER 16GB (int8 convrot 모델 세트)
- ⚠ 모델은 Qwen Research License(연구·평가용)입니다. 협찬·외주·판매용 등 상업 작업에 모델을 쓰려면 Qwen에 먼저 허락을 받으세요. [자세히](Qwen-Image-2.1/README.md#-라이선스-상업-이용-주의)

## YuE2 Music

가사와 스타일로 보컬·반주가 있는 곡을 생성합니다. **[설치 ZIP 다운로드](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/download/yue2-latest/2BZ-YuE2-installer.zip)**는 기존 ComfyUI Torch를 보존하며, Torch 2.12.1+cu130에서 설치·43.48초 생성 검증을 완료했습니다. 모델 약 7.8GB 자동 다운로드, 별도 subprocess 실행 환경과 한국어 예제 워크플로를 포함합니다.

ZIP 압축을 풀고 ComfyUI를 종료한 뒤 `YuE2/Install-YuE2.bat`을 실행하세요. YuE2와 ABC Studio v0.4.8을 함께 설치합니다. [릴리스 안내](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/latest). [설치·사용 가이드](YuE2/START-HERE-ko.md) · [검증 범위와 남은 한계](YuE2/VALIDATION.md). Windows·NVIDIA 대상 시험 배포이며 모델 가중치는 CC BY-NC 4.0입니다.

## FastH3 + USDU Video Restore

기존 영상을 약 1MP로 정규화한 뒤 MiniMax H3 Fast 모델과 USDU 타일 복원으로 확대합니다. v1.2.1은 2배이며, 타일 크기는 정규화된 입력에 자동으로 맞춥니다. FHD 고정 출력은 아닙니다.

**[설치 ZIP 다운로드 · v1.2.1](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/tag/v1.2.1)** → Assets의 `2BZ-FastH3-USDU-installer-v1.2.1.zip`을 받으세요. `Source code (zip)`이 아닙니다. [처음 시작하기](FastH3-USDU/START-HERE-ko.md).

- 기본 복원 강도: `denoise 0.20`
- v1.2.1 기본 출력 배율: `2x`
- 기본 프롬프트: 인종·성별을 지정하지 않는 범용 복원 지시 + 선택 추가 묘사
- 권장 입력 길이: 약 5초
- 기존 실행 환경: RTX 3090 24GB. 메인 RTX 4070 Ti SUPER 16GB / RAM 32GB도 업스케일 성공(사용자 확인). 새 v1.2.1 설치기로 깨끗한 환경 전체 설치·렌더 검증은 미완료.
- 최종 선택: FastH3 USDU. 같은 15초·2스텝·denoise 0.20 비교에서 일반 H3+Turbo 96분37초 → FastH3 USDU 48분40초. 단일 노드는47분36초였으나 사용자 검토에서 더 변형되어 미채택. [조건·한계](FastH3-USDU/BENCHMARK.md).
- OOM 때만 [선택적 메모리 보완](FastH3-USDU/MEMORY-ko.md). 기본 그래프는 추가 KJNodes 없이 유지합니다.
- 상세 설치법: [FastH3-USDU/README.md](FastH3-USDU/README.md)

## TooBusy AI Photoshop Bridge

자체 제작 Photoshop 패널에서 이미지 싱크, 별도 결과 창, 모델 교체·LoRA 배합과 라인아트·뎁스·포즈 제어를 사용합니다. **기존 SD-PPP 제품도 계속 제공하며, 서로 별도 제품입니다.**

**[Bridge 설치 ZIP · v0.2.4](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/tag/photoshop-bridge-v0.2.4)** · [설치 안내](Photoshop-Bridge/START-HERE-ko.md) · [기능과 검증 범위](Photoshop-Bridge/README.md)

Windows용 기존 ComfyUI에 필요한 노드·모델·플러그인을 추가하는 시험 배포입니다. 새 ComfyUI를 설치하지 않습니다. 의뢰인 PC의 전체 설치·최종 생성은 추가 검수 대상입니다.

## Photoshop AI (SD-PPP)

포토샵에서 그린 선화를 ComfyUI로 채색하고 결과를 포토샵 레이어로 되돌려받습니다. 설치 도우미가 노드·모델·플러그인·워크플로우를 한 번에 잡아줍니다.

[SD-PPP 설치 ZIP · v0.1.4](https://github.com/nicekriss/2BZ-ComfyUI-Workflows/releases/tag/photoshop-sdppp-v0.1.4) · [처음 시작하기](Photoshop-SDPPP/START-HERE-ko.md) · [상세 설명](Photoshop-SDPPP/README.md)

- 선화 구조 유지 강도 조절, t2i / i2i 전환, 붓터치 LoRA 켜고 끄기
- 플러그인 입력창 포커스 문제 자동 패치 (해시 일치 시에만, 복원 가능)
- 확인한 환경: Windows 11 + RTX 3090 + Photoshop 2026. 8GB 환경은 미검증

## 주의

이 저장소는 워크플로우, 설치 도우미, 자체 제작 Photoshop Bridge와 오디오 커터를 제공합니다. 오디오 커터 Windows ZIP에는 Python·FFmpeg 등 실행 구성요소가 포함되며 [별도 고지](Audio-Cutter/THIRD_PARTY_NOTICES.md)를 따릅니다. 모델, ComfyUI, 타사 커스텀 노드와 CUDA 커널은 포함하거나 재배포하지 않습니다. 각 파일은 안내된 원본 배포처에서 직접 받습니다.

## 제작

- 기획·테스트: [너무바쁜베짱이](https://www.youtube.com/@toobusyAI)
- GitHub: [nicekriss](https://github.com/nicekriss)

이 저장소의 자체 제작 워크플로우·문서·설치 스크립트는 [MIT License](LICENSE)로 배포합니다. 타사 구성요소에는 각 원저작자의 라이선스가 적용됩니다.
