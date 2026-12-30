import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

// Radius tokens from the Rally spec.
class AppRadius {
  static const xs = 8.0; // bar chart tops, small tags
  static const sm = 12.0; // buttons, inputs, icon boxes
  static const md = 16.0; // cards, grouped lists
  static const lg = 24.0; // hero card
  static const xl = 28.0; // floating bottom bar, sheet top corners
  static const pill = 999.0; // chips, toggles, progress tracks
}

// Holds the colors that ColorScheme has no slot for.
class AppExtraColors extends ThemeExtension<AppExtraColors> {
  const AppExtraColors({
    required this.surfaceAlt,
    required this.textSec,
    required this.textMuted,
    required this.accent,
    required this.success,
    required this.warning,
    required this.info,
    required this.overlay,
  });

  final Color surfaceAlt; // chips, icon boxes, bar tracks, inactive
  final Color textSec; // subtitles, helper text
  final Color textMuted; // captions, hints, inactive icons
  final Color accent; // streak flame, progress fills, highlights
  final Color success;
  final Color warning;
  final Color info;
  final Color overlay;

  // Hero card and avatar only: primary to accent at 135 degrees.
  LinearGradient heroGradient(Color primary) => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accent],
  );

  @override
  AppExtraColors copyWith({
    Color? surfaceAlt,
    Color? textSec,
    Color? textMuted,
    Color? accent,
    Color? success,
    Color? warning,
    Color? info,
    Color? overlay,
  }) {
    return AppExtraColors(
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      textSec: textSec ?? this.textSec,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      overlay: overlay ?? this.overlay,
    );
  }

  @override
  AppExtraColors lerp(ThemeExtension<AppExtraColors>? other, double t) {
    if (other is! AppExtraColors) return this;
    return AppExtraColors(
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textSec: Color.lerp(textSec, other.textSec, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
    );
  }
}

// Usage: context.extra.textSec, context.extra.accent, and so on.
extension AppThemeX on BuildContext {
  AppExtraColors get extra => Theme.of(this).extension<AppExtraColors>()!;
}
final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.system);
class AppTheme {
  // Shared shape of both themes: Sora (weights 400, 600, 700 only), radius 12
  // for buttons and inputs, radius 16 bordered cards, pill chips, 28 sheets.
  static ThemeData _build({
    required Brightness brightness,
    required ColorScheme scheme,
    required AppExtraColors extra,
    required Color background,
    required Color surface,
    required Color surfaceAlt,
    required Color border,
    required Color text,
    required Color textMuted,
    required Color primary,
    required Color onPrimary,
    required Color overlay,
  }) {
    final base = ThemeData(brightness: brightness);
    final sora = GoogleFonts.soraTextTheme(base.textTheme,
    ).apply(bodyColor: text, displayColor: text);

    // Type scale: display 40/700, headline 28/700, title 20/600,
    // bodyLarge 16/600, body 14/400, caption 12/400.
    final textTheme = sora.copyWith(
      displayLarge: GoogleFonts.sora(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 1.1,
        color: text,
      ),
      headlineLarge: GoogleFonts.sora(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.15,
        color: text,
      ),
      titleLarge: GoogleFonts.sora(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: text,
      ),
      bodyLarge: GoogleFonts.sora(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: text,
      ),
      bodyMedium: GoogleFonts.sora(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: text,
      ),
      bodySmall: GoogleFonts.sora(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMuted,
      ),
      
      labelLarge: GoogleFonts.sora(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: text,
      ),
    );

    OutlineInputBorder inputBorder(Color c) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.sm),
      borderSide: BorderSide(color: c, width: 1),
    );
    
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.sm),
    );
    final buttonText = GoogleFonts.sora(
      fontSize: 16,
      fontWeight: FontWeight.w600,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: background,
      colorScheme: scheme,
      textTheme: textTheme,
      extensions: [extra],
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 16,
        titleTextStyle: GoogleFonts.sora(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: text,
        ),
        iconTheme: IconThemeData(color: text, size: 20),
        actionsIconTheme: IconThemeData(color: text, size: 20),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        isDense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        hintStyle: GoogleFonts.sora(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: textMuted,
        ),
        prefixIconColor: textMuted,
        suffixIconColor: textMuted,
        border: inputBorder(border),
        enabledBorder: inputBorder(border),
        focusedBorder: inputBorder(primary),
        errorBorder: inputBorder(scheme.error),
        focusedErrorBorder: inputBorder(scheme.error),
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size.fromHeight(48),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          side: BorderSide(color: border, width: 1),
          minimumSize: const Size.fromHeight(48),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: GoogleFonts.sora(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceAlt,
        selectedColor: primary,
        side: BorderSide.none,
        shape: const StadiumBorder(),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        
        labelStyle: GoogleFonts.sora(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: text,
        ),
        secondaryLabelStyle: GoogleFonts.sora(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: onPrimary,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? onPrimary : text,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? primary : border,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? primary : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(onPrimary),
        side: BorderSide(color: border, width: 1.5),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: extra.accent,
        linearTrackColor: surfaceAlt,
        circularTrackColor: surfaceAlt,
        linearMinHeight: 8,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: overlay,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),
      // The floating look (12 from the edges, radius 28) comes from wrapping
      // the NavigationBar in a Container with margin and a ClipRRect.
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: 20,
            color: s.contains(WidgetState.selected) ? primary : textMuted,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => GoogleFonts.sora(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: s.contains(WidgetState.selected) ? primary : textMuted,
          ),
        ),
      ),
    );
  }

  static final ThemeData dark = _build(
    brightness: Brightness.dark,
    background: DarkColors.background,
    surface: DarkColors.surface,
    surfaceAlt: DarkColors.surfaceAlt,
    border: DarkColors.border,
    text: DarkColors.text,
    textMuted: DarkColors.textMuted,
    primary: DarkColors.primary,
    onPrimary: DarkColors.onPrimary,
    overlay: DarkColors.overlay,
    scheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: DarkColors.primary,
      onPrimary: DarkColors.onPrimary,
      secondary: DarkColors.accent,
      onSecondary: DarkColors.background,
      error: DarkColors.error,
      onError: DarkColors.background,
      surface: DarkColors.background,
      onSurface: DarkColors.text,
      onSurfaceVariant: DarkColors.textSec,
      surfaceContainer: DarkColors.surface,
      surfaceContainerHighest: DarkColors.surfaceAlt,
      secondaryContainer: DarkColors.surfaceAlt,
      onSecondaryContainer: DarkColors.text,
      outline: DarkColors.border,
      outlineVariant: DarkColors.border,
    ),
    extra: const AppExtraColors(
      surfaceAlt: DarkColors.surfaceAlt,
      textSec: DarkColors.textSec,
      textMuted: DarkColors.textMuted,
      accent: DarkColors.accent,
      success: DarkColors.success,
      warning: DarkColors.warning,
      info: DarkColors.info,
      overlay: DarkColors.overlay,
    ),
  );

  static final ThemeData light = _build(
    brightness: Brightness.light,
    background: LightColors.background,
    surface: LightColors.surface,
    surfaceAlt: LightColors.surfaceAlt,
    border: LightColors.border,
    text: LightColors.text,
    textMuted: LightColors.textMuted,
    primary: LightColors.primary,
    onPrimary: LightColors.onPrimary,
    overlay: LightColors.overlay,
    scheme: const ColorScheme(
      brightness: Brightness.light,
      primary: LightColors.primary,
      onPrimary: LightColors.onPrimary,
      secondary: LightColors.accent,
      onSecondary: Colors.white,
      error: LightColors.error,
      onError: Colors.white,
      surface: LightColors.background,
      onSurface: LightColors.text,
      onSurfaceVariant: LightColors.textSec,
      surfaceContainer: LightColors.surface,
      surfaceContainerHighest: LightColors.surfaceAlt,
      secondaryContainer: LightColors.surfaceAlt,
      onSecondaryContainer: LightColors.text,
      outline: LightColors.border,
      outlineVariant: LightColors.border,
    ),
    extra: const AppExtraColors(
      surfaceAlt: LightColors.surfaceAlt,
      textSec: LightColors.textSec,
      textMuted: LightColors.textMuted,
      accent: LightColors.accent,
      success: LightColors.success,
      warning: LightColors.warning,
      info: LightColors.info,
      overlay: LightColors.overlay,
    ),
  );
  
}

