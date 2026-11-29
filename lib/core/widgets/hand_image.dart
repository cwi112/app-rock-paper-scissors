import 'package:material_ui/material_ui.dart';

import '../../game/hand.dart';

/// 가위·바위·보 그림. [hand]가 없으면 물음표를 보여 준다.
class HandImage extends StatelessWidget {
  const HandImage({super.key, required this.hand, this.size = 72});

  final Hand? hand;
  final double size;

  @override
  Widget build(BuildContext context) {
    final hand = this.hand;
    if (hand == null) {
      return SizedBox.square(
        dimension: size,
        child: Icon(
          Icons.help_outline_rounded,
          size: size * 0.6,
          color: Theme.of(context).colorScheme.outline,
        ),
      );
    }
    return Image.asset(
      hand.asset,
      width: size,
      height: size,
      semanticLabel: hand.label,
      filterQuality: FilterQuality.medium,
    );
  }
}
