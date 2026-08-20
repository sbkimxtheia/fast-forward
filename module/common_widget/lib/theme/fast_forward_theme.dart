import 'package:ff_common_widget/theme/fonts.dart';
import 'package:flutter/material.dart';

@immutable
class FastForwardThemePalette extends ThemeExtension<FastForwardThemePalette> {
  final Color backgroundBase;
  final Color backgroundMuted;
  final Color surfaceBase;
  final Color surfaceRaised;
  final Color surfaceHighlight;
  final Color borderSubtle;
  final Color borderStrong;
  final Color accentGlow;
  final Color success;
  final Color warning;
  final Color danger;

  const FastForwardThemePalette({
    required this.backgroundBase,
    required this.backgroundMuted,
    required this.surfaceBase,
    required this.surfaceRaised,
    required this.surfaceHighlight,
    required this.borderSubtle,
    required this.borderStrong,
    required this.accentGlow,
    required this.success,
    required this.warning,
    required this.danger,
  });

  factory FastForwardThemePalette.dark(Color accentColor) {
    return FastForwardThemePalette(
      backgroundBase: const Color(0xFF05070B),
      backgroundMuted: const Color(0xFF0A0D12),
      surfaceBase: const Color(0xFF11151C),
      surfaceRaised: const Color(0xFF171C24),
      surfaceHighlight: const Color(0xFF1B2230),
      borderSubtle: Colors.white.withAlpha(18),
      borderStrong: Colors.white.withAlpha(32),
      accentGlow: accentColor.withAlpha(72),
      success: const Color(0xFF4ADE80),
      warning: const Color(0xFFFBBF24),
      danger: const Color(0xFFFF6B6B),
    );
  }

  @override
  FastForwardThemePalette copyWith({
    Color? backgroundBase,
    Color? backgroundMuted,
    Color? surfaceBase,
    Color? surfaceRaised,
    Color? surfaceHighlight,
    Color? borderSubtle,
    Color? borderStrong,
    Color? accentGlow,
    Color? success,
    Color? warning,
    Color? danger,
  }) {
    return FastForwardThemePalette(
      backgroundBase: backgroundBase ?? this.backgroundBase,
      backgroundMuted: backgroundMuted ?? this.backgroundMuted,
      surfaceBase: surfaceBase ?? this.surfaceBase,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      surfaceHighlight: surfaceHighlight ?? this.surfaceHighlight,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderStrong: borderStrong ?? this.borderStrong,
      accentGlow: accentGlow ?? this.accentGlow,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  FastForwardThemePalette lerp(ThemeExtension<FastForwardThemePalette>? other, double t) {
    if (other is! FastForwardThemePalette) {
      return this;
    }

    return FastForwardThemePalette(
      backgroundBase: Color.lerp(backgroundBase, other.backgroundBase, t) ?? backgroundBase,
      backgroundMuted: Color.lerp(backgroundMuted, other.backgroundMuted, t) ?? backgroundMuted,
      surfaceBase: Color.lerp(surfaceBase, other.surfaceBase, t) ?? surfaceBase,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t) ?? surfaceRaised,
      surfaceHighlight: Color.lerp(surfaceHighlight, other.surfaceHighlight, t) ?? surfaceHighlight,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t) ?? borderSubtle,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t) ?? borderStrong,
      accentGlow: Color.lerp(accentGlow, other.accentGlow, t) ?? accentGlow,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
    );
  }
}

class FastForwardTheme {
  static const Color defaultAccentColor = Color(0xFF7C8DFF);

  static ThemeData dark({Color accentColor = defaultAccentColor}) {
    final palette = FastForwardThemePalette.dark(accentColor);
    final schemeSeed = ColorScheme.fromSeed(seedColor: accentColor, brightness: Brightness.dark);
    final colorScheme = schemeSeed.copyWith(
      primary: accentColor,
      onPrimary: Colors.white,
      secondary: Color.lerp(accentColor, const Color(0xFF7EE7FF), 0.35) ?? accentColor,
      tertiary: const Color(0xFF7EE7FF),
      error: palette.danger,
      surface: palette.surfaceBase,
      onSurface: const Color(0xFFF8FAFC),
      onSurfaceVariant: const Color(0xFF9AA4B2),
      outline: palette.borderStrong,
      outlineVariant: palette.borderSubtle,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: Colors.white,
      onInverseSurface: const Color(0xFF0B0E13),
      surfaceTint: Colors.transparent,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
    );

    final textTheme = base.textTheme
        .apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
          fontFamily: Fonts.Pretendard,
          package: 'ff_common_widget',
        )
        .copyWith(
          headlineLarge: base.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.8),
          headlineMedium: base.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.6),
          titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
          titleMedium: base.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          titleSmall: base.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          bodyLarge: base.textTheme.bodyLarge?.copyWith(),
          bodyMedium: base.textTheme.bodyMedium?.copyWith(
            package: 'ff_common_widget',
          ),
          labelLarge: base.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        );

    final baseShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    );
    final inputShape = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: palette.borderSubtle),
    );

    return base.copyWith(
      textTheme: textTheme,
      scaffoldBackgroundColor: palette.backgroundBase,
      canvasColor: palette.backgroundBase,
      dividerColor: palette.borderSubtle,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: palette.backgroundBase,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: palette.surfaceRaised,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: palette.borderSubtle),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: palette.surfaceHighlight,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: palette.borderSubtle),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: palette.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surfaceRaised,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        labelStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurfaceVariant.withAlpha(170),
        ),
        border: inputShape,
        enabledBorder: inputShape,
        focusedBorder: inputShape.copyWith(
          borderSide: BorderSide(color: accentColor, width: 1.3),
        ),
        errorBorder: inputShape.copyWith(
          borderSide: BorderSide(color: palette.danger),
        ),
        focusedErrorBorder: inputShape.copyWith(
          borderSide: BorderSide(color: palette.danger, width: 1.3),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: palette.surfaceRaised,
        selectedColor: accentColor.withAlpha(42),
        secondarySelectedColor: accentColor.withAlpha(42),
        side: BorderSide(color: palette.borderSubtle),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        labelStyle: textTheme.labelMedium?.copyWith(color: colorScheme.onSurface),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 35),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          shape: baseShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.onSurface,
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.onSurface,
          minimumSize: const Size(0, 48),
          side: BorderSide(color: palette.borderStrong),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape: baseShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colorScheme.onSurfaceVariant,
        textColor: colorScheme.onSurface,
        tileColor: palette.surfaceRaised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: accentColor,
        circularTrackColor: palette.surfaceHighlight,
        linearTrackColor: palette.surfaceHighlight,
      ),
      extensions: <ThemeExtension<dynamic>>[
        palette,
      ],
    );
  }
}

extension FastForwardThemeContext on BuildContext {
  FastForwardThemePalette get ffPalette {
    return Theme.of(this).extension<FastForwardThemePalette>() ?? FastForwardThemePalette.dark(FastForwardTheme.defaultAccentColor);
  }
}
