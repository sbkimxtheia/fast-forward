import 'package:ff_common_widget/theme/fast_forward_theme.dart';
import 'package:flutter/material.dart';

/// 일반적으로 자주 쓰이는 텍스트 스타일을 BuildContext에서 쉽게 접근할 수 있도록 하는 확장
extension TextStylesExtension on BuildContext {
  /// 현재 테마의 텍스트 스타일들
  TextTheme get textStyles => Theme.of(this).textTheme;
  
  /// 현재 테마의 컬러 스킴
  ColorScheme get colors => Theme.of(this).colorScheme;
  
  /// 현재 테마의 팔레트
  FastForwardThemePalette get palette => ffPalette;
}


