import 'package:flutter/material.dart';
import 'package:flutter_theme_example/custom_theme.dart';

final lightTheme = _theme(Brightness.light, LightTheme());
final darkTheme = _theme(Brightness.dark, DarkTheme());

ThemeData _theme(Brightness brightness, AppThemeExtension ext) {
  return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: ext.background,
      colorScheme: ColorScheme.fromSeed(
        brightness: brightness,
        seedColor: ext.main,
      ),
      extensions: [ext]);
}

/// 테마를 조금 더 편하게 사용할 수 있게 구현
/// extension 키워드는 BuildContext 클래스를 확장해주는 기능
/// BuildContext 클래스의 추가적인 메서드를 구현할 수 있는 키워드
extension BuildContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  AppThemeExtension get appColor => theme.extension<AppThemeExtension>()!;
}
