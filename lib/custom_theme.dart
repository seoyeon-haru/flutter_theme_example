import 'package:flutter/material.dart';

/// AppThemeExtension 에 빨간 줄이 뜨게 되는데
/// create 2 missing override 를 선택해주면 됨 => ThemeExtension 구현할 때 두 메서드 재정의 필요
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  AppThemeExtension({
    required this.main,
    required this.mainLight,
    required this.sub,
    required this.background,
  });

  final Color main;
  final Color mainLight;
  final Color sub;
  final Color background;
  @override

  /// this => 구현 안할거라 자기 자신 리턴
  ThemeExtension<AppThemeExtension> copyWith() => this;

  @override
  ThemeExtension<AppThemeExtension> lerp(

      /// 새로운 색상이 null 일 수도 있다고 알려주고 있음
      covariant AppThemeExtension? other,
      double t) {
    // 이때를 위해서
    if (other == null) {
      return this;
    }
    return AppThemeExtension(
      // 강제로 null 이 아니게 !
      main: Color.lerp(main, other.main, t)!,
      mainLight: Color.lerp(mainLight, other.mainLight, t)!,
      sub: Color.lerp(sub, other.sub, t)!,
      background: Color.lerp(background, other.background, t)!,
    );
  }
}

class LightTheme extends AppThemeExtension {
  LightTheme({
    super.main = Colors.red,
    super.mainLight = const Color(0xAAFF0000),
    super.sub = const Color(0xFFFFF000),
    super.background = Colors.white,
  });
}

class DarkTheme extends AppThemeExtension {
  DarkTheme({
    super.main = const Color(0xFF0000FF),
    super.mainLight = const Color(0xAA0000FF),
    super.sub = const Color(0xFFFF00FF),
    super.background = Colors.black,
  });
}
