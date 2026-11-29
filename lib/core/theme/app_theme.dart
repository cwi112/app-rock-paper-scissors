import 'package:material_ui/material_ui.dart';

/// 앱 전체 색·글꼴. 화면에서는 여기 값만 쓴다.
abstract final class AppTheme {
  static const Color seed = Color(0xFF5C6BC0);
  static const String fontFamily = 'Pretendard';

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
    return ThemeData(
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}

/// 승·무·패 색. 밝은/어두운 테마에 맞춰 달라진다.
extension OutcomeColors on ColorScheme {
  Color get win =>
      brightness == Brightness.light ? const Color(0xFF2E7D32) : const Color(0xFF81C784);
  Color get draw => outline;
  Color get lose => error;
}
