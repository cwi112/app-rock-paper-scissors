import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/number_format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/hand_image.dart';
import '../../../game/game_controller.dart';
import '../../../game/hand.dart';

/// 나 vs 컴퓨터 그림과 결과 문구.
class BattleView extends StatelessWidget {
  const BattleView({
    super.key,
    required this.me,
    required this.com,
    required this.outcome,
    required this.rolling,
  });

  final Hand? me;
  final Hand? com;

  /// 결과가 나오기 전(처음, 굴리는 중)에는 null.
  final Outcome? outcome;
  final bool rolling;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (meColor, comColor) = switch (outcome) {
      Outcome.win => (scheme.win, null),
      Outcome.lose => (null, scheme.lose),
      _ => (null, null),
    };
    // 화면 높이가 낮아도 넘치지 않게 카드 크기를 남는 공간에 맞춘다.
    return LayoutBuilder(
      builder: (context, constraints) {
        const vsWidth = 56.0, reserved = 96.0; // VS 글자 폭, 제목+결과 문구 높이
        final size = min(
          (constraints.maxWidth - vsWidth) / 2,
          constraints.maxHeight - reserved,
        ).clamp(48.0, 200.0);
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _HandSlot(title: '나', hand: me, highlight: meColor, size: size),
                SizedBox(
                  width: vsWidth,
                  child: Text(
                    'VS',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: scheme.outline, fontWeight: FontWeight.w700),
                  ),
                ),
                _HandSlot(title: '컴퓨터', hand: com, highlight: comColor, size: size),
              ],
            ),
            const SizedBox(height: 16),
            _ResultText(outcome: outcome, rolling: rolling),
          ],
        );
      },
    );
  }
}

class _HandSlot extends StatelessWidget {
  const _HandSlot({required this.title, required this.hand, required this.size, this.highlight});

  final String title;
  final Hand? hand;
  final double size;
  final Color? highlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SizedBox.square(
          dimension: size,
          child: AppCard(
            borderColor: highlight,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 150),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: FittedBox(
                key: ValueKey(hand),
                child: HandImage(hand: hand, size: 120),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ResultText extends StatelessWidget {
  const _ResultText({required this.outcome, required this.rolling});

  final Outcome? outcome;
  final bool rolling;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bet = GameController.bet.withComma;
    final (message, color) = rolling
        ? ('가위, 바위, 보!', scheme.primary)
        : switch (outcome) {
            Outcome.win => ('이겼어요! +$bet P', scheme.win),
            Outcome.lose => ('졌어요… -$bet P', scheme.lose),
            Outcome.draw => ('비겼어요. 한 번 더!', scheme.draw),
            null => ('아래에서 하나를 골라 주세요', scheme.onSurfaceVariant),
          };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Text(
        message,
        key: ValueKey(message),
        style: Theme.of(context).textTheme.titleLarge
            ?.copyWith(color: color, fontWeight: FontWeight.w700),
      ),
    );
  }
}
