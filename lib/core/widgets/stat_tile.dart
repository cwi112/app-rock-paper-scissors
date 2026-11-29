import 'package:material_ui/material_ui.dart';

import 'app_card.dart';

/// 이름 + 숫자 한 칸. (승·무·패 같은 통계)
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 10),
      color: color.withValues(alpha: 0.10),
      child: Column(
        children: [
          Text(label, style: text.labelLarge?.copyWith(color: color)),
          Text(
            value,
            style: text.titleLarge?.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
