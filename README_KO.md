# Kaoru Character & Week Mod (Psych Engine)

## 설치
1. 압축을 풀고 `KaoruMod` 폴더를 Psych Engine 설치 폴더의 `mods/` 안에 복사합니다.
2. 게임의 모드 메뉴에서 활성화합니다.
3. Story Mode에서 `Kaoru Week`를 선택하거나 Freeplay에서 `Barefoot Bounce`를 선택합니다.
4. 차트 에디터 목록에 캐릭터가 표시되지 않는 빌드에서는 `integration/characterList.append.txt`의 `kaoru`, `shinji` 두 줄을 해당 엔진의 `assets/data/characterList.txt`에 추가합니다.
5. 캐릭터 위치/카메라 오프셋과 차트 노트는 필요하면 Character Editor / Chart Editor에서 조정하세요.

## 포함 내용
- 캐릭터: `characters/kaoru.json`, `images/characters/kaoru.png`, `images/characters/kaoru.xml`
- Story Menu 캐릭터: `images/menucharacters/kaoru.json`, `.png`, `.xml` (주차 화면 Null Reference 방지)
- Kaoru Week 전용 글자 이미지: `images/storymenu/kaoru-week.png`
- 글자 이미지 제작에 사용된 폰트 및 라이선스: `fonts/PressStart2P-Regular.ttf`, `fonts/OFL-PRESS-START-2P.txt`
- Shinji 스프라이트·애니메이션 정의: `characters/shinji.json`, `images/characters/shinji.png`, `images/characters/shinji.xml`
- Kaoru와 Shinji의 메뉴 캐릭터 및 아이콘: `images/menucharacters/shinji.*`, `images/icons/icon-shinji.png`
- 3상태 HUD: `data/barefoot-bounce/shinji_health_icons.lua`가 가운데(1번) 거품 표정을 기본으로, 플레이어 체력 20% 미만에는 왼쪽(0번) 혼절 표정, 상대가 밀리는 상태(체력 80% 초과)에는 오른쪽(2번) 혼절 표정을 표시합니다.
- 체력 아이콘 및 모드 팩 메타데이터: `images/icons/icon-kaoru.png`, `pack.json`, `pack.png`
- 오리지널 인스트루멘털 곡 `Barefoot Bounce` (120 BPM, 약 59.4초): `songs/barefoot-bounce/Inst.ogg`
- 난이도별 차트: Easy / Normal / Hard (`data/barefoot-bounce/`)
- Story Mode 주차 및 Freeplay 등록: `weeks/kaoru-week.json`
- 커스텀 스테이지: `stages/kaoru_stone.json`, `stages/kaoru_stone.lua`, `images/stages/kaoru_stone_statue_stage.png`
- 차트에는 `kaoru_stone` 무대, 상대 캐릭터 `kaoru`, 플레이어 캐릭터 `shinji`가 설정되어 있습니다.

## Shinji 스프라이트 및 배치
Shinji 시트는 원본과 같은 1500×1712 캔버스, 5×4 배열, 300×428 프레임을 유지합니다(사용 프레임 16개, 마지막 줄의 나머지 셀은 비움). 마이크를 제거하고 눈의 모양·시선은 유지하면서, 어깨를 움츠리고 손과 무릎을 몸쪽으로 모아 소심한 성격을 드러내도록 했습니다. idle의 떨림 동작과 방향별 몸통 기울기·팔 동작·웅크림 포즈는 원본과 구별됩니다. 방향별 miss 프레임은 회색 석상 표현입니다. 플레이어 쪽 Shinji는 `[770, 113]`, 상대 쪽 Kaoru는 `[0, 100]`에 배치해 기본 idle 프레임의 발바닥 선을 맞췄습니다. 각 차트 난이도에서 Shinji가 플레이어, Kaoru가 상대 캐릭터로 표시됩니다.

## 위크 이미지 안내
Psych Engine 1.0.4는 Story Menu의 위크 목록 항목을 `images/storymenu/<week-id>.png` 이미지로 표시합니다. 이에 맞춰 `kaoru-week` ID용 투명 PNG 글자 이미지 `KAORU WEEK`를 추가했습니다. 위크 목록의 표시를 위해 폰트 파일을 게임 전역에 덮어쓰지 않으며, 이미지는 이 Kaoru Week에만 적용됩니다. 폰트 파일은 이미지의 출처·수정용으로 모드 안에 포함했습니다.

## 상단 위크 제목 폰트 적용 (선택 사항)
Story Mode 오른쪽 위의 스토리 제목(Kaoru Week는 `A STONY ENCORE`)은 Psych Engine 1.0.4의 `StoryMenuState.hx`가 기본 `vcr.ttf`를 지정하므로 모드 파일만으로 제목의 실제 폰트를 바꿀 수 없습니다. 이 ZIP에는 `integration/PsychEngine_1.0.4_StoryMenuState_font.patch`를 넣었습니다. 엔진 소스 저장소 루트에서 `patch -p1 < mods/KaoruMod/integration/PsychEngine_1.0.4_StoryMenuState_font.patch`를 실행하면 `kaoru-week`에만 `PressStart2P-Regular.ttf`가 적용되고, 다른 주차는 기본 폰트를 유지합니다. 패치 파일 적용 전에 `source/states/StoryMenuState.hx`를 백업하고, `KaoruMod`를 `mods/` 아래에 설치·활성화한 상태에서 엔진을 다시 빌드하세요. 이 패치는 공식 Psych Engine 1.0.4 소스를 대상으로 시험했습니다. 컴파일된 기존 엔진이나 소스 코드가 없는 배포본에는 자동 적용되지 않습니다.

## 참고/조정
세 난이도 차트는 120 BPM 그리드에 맞춘 자동 시작 패턴입니다. 실제 게임에서 곡과 노트 타이밍을 테스트한 뒤 Chart Editor에서 세부 조정할 수 있습니다. 스프라이트 위치와 애니메이션 오프셋은 Psych Engine 빌드별 화면 결과에 따라 Character Editor에서 미세 조정할 수 있습니다.

이 패키지는 Psych Engine 1.0.4 공식 `example_mods/modTemplate.zip`의 모드 폴더 규격과 1.0.4 태그 소스의 아이콘·메뉴 캐릭터 로딩 경로를 기준으로 구성했습니다. ZIP 안의 `KaoruMod/` 폴더를 Psych Engine 설치본의 `mods/` 아래에 복사하면 됩니다.

주차 화면에서 `MenuCharacter.hx` 오류가 나지 않도록 `weekCharacters`가 참조하는 Kaoru와 Shinji의 JSON 및 Sparrow PNG/XML을 포함했습니다.

## 공식 형식 및 글꼴 참고
- Psych Engine 1.0.4 릴리스: https://github.com/ShadowMario/FNF-PsychEngine/releases/tag/1.0.4
- Psych Engine 1.0.4 모드 템플릿: https://github.com/ShadowMario/FNF-PsychEngine/tree/1.0.4/example_mods
- 1.0.4 HealthIcon 리소스 경로 로더: https://github.com/ShadowMario/FNF-PsychEngine/blob/1.0.4/source/objects/HealthIcon.hx
- Google Fonts Press Start 2P 및 SIL Open Font License: https://github.com/google/fonts/tree/main/ofl/pressstart2p
