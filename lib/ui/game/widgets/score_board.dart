import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/stat_tile.dart';

/// 승·무·패 세 칸.
class ScoreBoard extends StatelessWidget {
  const ScoreBoard({super.key, required this.wins, required this.draws, required this.losses});

  final int wins;
  final int draws;
  final int losses;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tiles = [
      StatTile(label: '승', value: '$wins', color: scheme.win),
      StatTile(label: '무', value: '$draws', color: scheme.draw),
      StatTile(label: '패', value: '$losses', color: scheme.lose),
    ];
    return Row(spacing: 8, children: [for (final tile in tiles) Expanded(child: tile)]);
  }
}
