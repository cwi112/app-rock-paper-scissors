import 'package:material_ui/material_ui.dart';

import '../../../core/utils/number_format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../game/game_controller.dart';

/// 보유 포인트 + 충전 버튼.
class PointCard extends StatelessWidget {
  const PointCard({super.key, required this.points, required this.onCharge});

  final int points;
  final VoidCallback onCharge;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      color: scheme.primaryContainer,
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('보유 포인트', style: text.labelLarge?.copyWith(color: scheme.onPrimaryContainer)),
                // 숫자가 바뀔 때 굴러가듯 올라가고 내려간다.
                TweenAnimationBuilder<int>(
                  tween: IntTween(end: points),
                  duration: const Duration(milliseconds: 400),
                  builder: (context, value, _) => Text(
                    '${value.withComma} P',
                    style: text.headlineMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: onCharge,
            icon: const Icon(Icons.add_rounded),
            label: Text(GameController.chargeAmount.withComma),
          ),
        ],
      ),
    );
  }
}
