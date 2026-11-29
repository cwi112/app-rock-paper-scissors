import 'package:material_ui/material_ui.dart';

import '../../../core/utils/number_format.dart';
import '../../../core/widgets/hand_image.dart';
import '../../../game/game_controller.dart';
import '../../../game/hand.dart';

/// 가위·바위·보 고르는 버튼 세 개.
class ChoiceBar extends StatelessWidget {
  const ChoiceBar({super.key, required this.onPick, required this.enabled});

  final ValueChanged<Hand> onPick;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '한 판에 ${GameController.bet.withComma} P',
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        Row(
          spacing: 8,
          children: [
            for (final hand in Hand.values)
              Expanded(
                child: _ChoiceButton(hand: hand, onTap: enabled ? () => onPick(hand) : null),
              ),
          ],
        ),
      ],
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({required this.hand, required this.onTap});

  final Hand hand;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonal(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Column(
        children: [
          HandImage(hand: hand, size: 56),
          const SizedBox(height: 4),
          Text(hand.label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
