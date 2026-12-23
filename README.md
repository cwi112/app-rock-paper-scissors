# 가위바위보

포인트를 걸고 컴퓨터와 가위바위보를 하는 앱입니다.

<img src="docs/screenshot.png" width="240" alt="가위바위보 게임 화면">

## 주요 기능

- 한 판에 1,000P, 이기면 얻고 지면 잃음
- 포인트 충전, 승 · 무 · 패 전적, 초기화
- 작은 화면 대응, 다크 모드

## 사용 기술

Flutter, `ChangeNotifier`

게임 규칙(`GameController`)과 화면을 나눠, 규칙만 따로 테스트합니다.

## 실행

```bash
fvm flutter pub get
fvm flutter run
```

## 출처

그림 [Fluent Emoji](https://github.com/microsoft/fluentui-emoji)(MIT) · 글꼴 [Pretendard](https://github.com/orioncactus/pretendard)(OFL)
