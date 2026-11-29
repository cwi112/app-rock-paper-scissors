import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/foundation.dart';
import 'package:rock_scissors_paper/core/theme/app_theme.dart';
import 'package:rock_scissors_paper/core/utils/asset_licenses.dart';
import 'package:rock_scissors_paper/core/utils/number_format.dart';
import 'package:rock_scissors_paper/game/game_controller.dart';
import 'package:rock_scissors_paper/game/hand.dart';
import 'package:rock_scissors_paper/ui/game/game_page.dart';

void main() {
  group('규칙', () {
    test('이기는 손', () {
      expect(Hand.rock.beats(Hand.scissors), isTrue);
      expect(Hand.paper.beats(Hand.rock), isTrue);
      expect(Hand.scissors.beats(Hand.paper), isTrue);
      expect(Hand.scissors.beats(Hand.rock), isFalse);
      for (final h in Hand.values) {
        expect(h.beats(h), isFalse);
      }
    });

    test('포인트 계산', () {
      final game = GameController(random: Random(1));
      expect(game.play(Hand.rock), isNull, reason: '포인트 없으면 못 함');

      game.charge();
      game.play(Hand.rock, com: Hand.scissors);
      game.play(Hand.rock, com: Hand.paper);
      game.play(Hand.rock, com: Hand.rock);
      expect((game.points, game.wins, game.losses, game.draws), (10000, 1, 1, 1));

      game.reset();
      expect((game.points, game.wins, game.lastResult), (0, 0, null));
    });

    test('글꼴·그림 라이선스 등록', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      AssetLicenses.register();
      final packages = await LicenseRegistry.licenses.expand((e) => e.packages).toSet();
      for (final (name, _) in AssetLicenses.entries) {
        expect(packages, contains(name));
      }
    });

    test('천 단위 쉼표', () {
      expect(0.withComma, '0');
      expect(1000.withComma, '1,000');
      expect(1234567.withComma, '1,234,567');
      expect((-1000).withComma, '-1,000');
    });
  });

  testWidgets('충전 후 한 판 하면 결과가 보인다', (tester) async {
    // 일반 휴대폰 크기 (390x844)
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: GamePage(controller: GameController()),
      ),
    );

    // 포인트 없이 누르면 안내
    await tester.tap(find.text('바위'));
    await tester.pump();
    expect(find.textContaining('포인트가 부족해요'), findsOneWidget);

    await tester.tap(find.text('10,000'));
    await tester.pumpAndSettle();
    expect(find.text('10,000 P'), findsOneWidget);

    await tester.tap(find.text('바위'));
    await tester.pump();
    expect(find.text('가위, 바위, 보!'), findsOneWidget);

    await tester.pump(GamePage.rollDuration + GamePage.rollTick);
    await tester.pumpAndSettle();
    expect(find.textContaining(RegExp('이겼어요|졌어요|비겼어요')), findsOneWidget);
  });
}
