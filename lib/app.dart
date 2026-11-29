import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'ui/game/game_page.dart';

class RpsApp extends StatelessWidget {
  const RpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '가위바위보',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const GamePage(),
    );
  }
}
