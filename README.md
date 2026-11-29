# 가위바위보 (Flutter)

포인트를 걸고 컴퓨터와 가위바위보를 하는 안드로이드·iOS 앱입니다.
2022년 Flutter를 처음 배우며 만든 앱을 2026년에 최신 버전으로 다시 정리했습니다.

<img src="docs/screenshot.png" width="280" alt="게임 화면">

## 기능

- 포인트 충전 (+10,000P). 포인트가 1,000P 미만이면 게임을 할 수 없고, 충전 안내가 뜬다
- 한 판에 1,000P: 이기면 +1,000P, 지면 -1,000P, 비기면 그대로
- 손을 고르면 컴퓨터 손이 0.7초 동안 섞이다가 결과가 나온다
- 승·무·패 전적, 확인 창을 거치는 초기화
- 다크 모드, 작은 화면에서도 넘치지 않는 레이아웃

## 기술

| 구분 | 내용 |
|---|---|
| 언어·프레임워크 | Dart 3.14, Flutter 3.50 (FVM으로 버전 고정) |
| 화면 | Material 3 (`material_ui` 패키지), Pretendard 글꼴 |
| 상태 관리 | `ChangeNotifier` + `ListenableBuilder` (외부 상태 관리 패키지 없음) |
| 테스트 | `flutter_test` 단위·위젯 테스트 |

## 구조

```
lib/
├─ main.dart, app.dart        앱 시작, 테마 연결
├─ core/                      화면과 무관하게 재사용하는 것
│  ├─ theme/                  색·글꼴, 승/무/패 색
│  ├─ utils/                  천 단위 쉼표, 글꼴·그림 라이선스 등록
│  └─ widgets/                AppCard · StatTile · HandImage
├─ game/                      게임 규칙 (Flutter 화면 코드 없음)
│  ├─ hand.dart               가위·바위·보, 승패 판정
│  └─ game_controller.dart    포인트·전적 관리
└─ ui/game/                   게임 화면과 화면 전용 위젯
```

## 설계 포인트

**1. 규칙과 화면 분리**
처음 버전은 한 화면 파일에 승패 계산, 포인트, UI가 모두 섞여 있었습니다.
규칙을 `GameController`로 빼서 화면 없이 테스트할 수 있게 했고, 컴퓨터 손은 `Random`을 주입받아 결과를 고정한 테스트도 가능합니다.

**2. 승패 판정을 조건문 대신 계산으로**
`if` 6개로 나열하던 판정을, 손의 순서(가위 0 · 바위 1 · 보 2)를 이용한 한 줄로 바꿨습니다.

```dart
bool beats(Hand other) => (index - other.index) % 3 == 1;
```

**3. 공통 컴포넌트**
카드 모양(`AppCard`), 통계 칸(`StatTile`), 손 그림(`HandImage`)을 공통 위젯으로 만들어 포인트·전적·대결·선택 버튼이 같은 모양을 공유합니다.

**4. 화면 크기 대응**
대결 카드 크기를 `LayoutBuilder`로 남는 가로·세로 공간 중 작은 쪽에 맞춰, 낮은 화면에서도 넘치지 않습니다. (테스트 중 실제로 넘침을 발견해 고친 부분)

## 2022 → 2026 리팩토링

| 항목 | 이전 | 이후 |
|---|---|---|
| Flutter | 3.3 (Dart 2.18) | 3.50 (Dart 3.14) |
| 안드로이드 빌드 | Groovy, Java | Kotlin 빌드 스크립트, Kotlin |
| iOS | 없음 | 추가 |
| 코드 | 화면 파일 1개 | 규칙 / 공통 위젯 / 화면 분리 |
| 이미지 | 인터넷 사진 (출처 불명) | 라이선스가 명확한 이모지 |
| 테스트 | 기본 예제 (실패 상태) | 규칙·포인트·화면·라이선스 테스트 5개 |

## 실행

```
fvm flutter pub get
fvm flutter run
fvm flutter test
fvm dart run flutter_launcher_icons   # 앱 아이콘을 바꿨을 때만
```

## 출처

- 손 그림·앱 아이콘: [Microsoft Fluent Emoji](https://github.com/microsoft/fluentui-emoji) — MIT 라이선스
- 글꼴: [Pretendard](https://github.com/orioncactus/pretendard) — SIL 오픈 폰트 라이선스

두 라이선스 원문은 앱 안 "오픈소스 라이선스" 화면에서 볼 수 있습니다.
