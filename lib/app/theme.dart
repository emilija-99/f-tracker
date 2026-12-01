import 'package:material_ui/material_ui.dart';

/// F-Tracker visual style: monochrome, minimal, black accents on white.
///
/// - Text: Inter (sans) for content, JetBrains Mono for labels, numbers,
///   dates and axis ticks.
/// - Section labels: small uppercase monospace with wide letter spacing.
/// - Cards: white, 1px light grey border, 8px corners, no shadow.
/// - Primary actions and the selected navigation item: solid black.
/// - Progress bars: black fill on light grey track.
abstract final class AppColors {
  static const ink = Color(0xFF111111);
  static const text = Color(0xFF1A1A1A);
  static const muted = Color(0xFF8A8A8A);
  static const border = Color(0xFFE4E4E4);
  static const track = Color(0xFFE6E6E6);
  static const surface = Color(0xFFFFFFFF);
  static const subtle = Color(0xFFF5F5F5);

  // Dark mode mirrors the light palette.
  static const inkDark = Color(0xFFF2F2F2);
  static const surfaceDark = Color(0xFF0E0E0E);
  static const borderDark = Color(0xFF2A2A2A);
  static const mutedDark = Color(0xFF8C8C8C);
  static const subtleDark = Color(0xFF1A1A1A);
}

/// Chart style for fl_chart (used from Phase 3):
/// primary series = smooth black line, 2px, filled black dots;
/// secondary series = dashed grey line with small grey dots;
/// area under primary = very light grey; grid = 1px light grey;
/// axis labels = JetBrains Mono, 11px, grey.
abstract final class ChartStyle {
  static const primaryLine = AppColors.ink;
  static const secondaryLine = Color(0xFF9E9E9E);
  static const area = Color(0x0F000000);
  static const grid = Color(0xFFEDEDED);
  static const lineWidth = 2.0;
  static const dashPattern = [4, 4];
}

TextStyle monoStyle({
  double size = 12,
  Color? color,
  FontWeight weight = FontWeight.w400,
  double letterSpacing = 0,
}) => TextStyle(
  fontFamily: 'JetBrainsMono',
  fontSize: size,
  color: color,
  fontWeight: weight,
  letterSpacing: letterSpacing,
);

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final ink = dark ? AppColors.inkDark : AppColors.ink;
  final surface = dark ? AppColors.surfaceDark : AppColors.surface;
  final border = dark ? AppColors.borderDark : AppColors.border;
  final muted = dark ? AppColors.mutedDark : AppColors.muted;

  final scheme = ColorScheme(
    brightness: brightness,
    primary: ink,
    onPrimary: surface,
    secondary: muted,
    onSecondary: surface,
    error: const Color(0xFFB3261E),
    onError: Colors.white,
    surface: surface,
    onSurface: ink,
    surfaceContainerHighest: dark ? AppColors.subtleDark : AppColors.subtle,
    outline: border,
    outlineVariant: border,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'Inter',
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));

  return base.copyWith(
    scaffoldBackgroundColor: surface,
    textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
    appBarTheme: AppBarTheme(
      backgroundColor: surface,
      foregroundColor: ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: ink,
      ),
      shape: Border(bottom: BorderSide(color: border)),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: shape.copyWith(side: BorderSide(color: border)),
    ),
    dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: ink,
        foregroundColor: surface,
        shape: shape,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ink,
        side: BorderSide(color: border),
        shape: shape,
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
      side: BorderSide(color: ink, width: 1.5),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: ink,
      linearTrackColor: dark ? AppColors.borderDark : AppColors.track,
      linearMinHeight: 6,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surface,
      indicatorColor: ink,
      iconTheme: WidgetStateProperty.resolveWith(
        (s) => IconThemeData(
          color: s.contains(WidgetState.selected) ? surface : ink,
        ),
      ),
      labelTextStyle: WidgetStatePropertyAll(monoStyle(size: 11, color: ink)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: ink),
      ),
    ),
  );
}
