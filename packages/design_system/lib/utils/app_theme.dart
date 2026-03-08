import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/border_radio.dart';
import '../tokens/sizes.dart';
import '../tokens/spacings.dart';

abstract class AppTheme {
  AppTheme._();

  // ──────────────────────────────────────────────────────
  //  Light Theme
  // ──────────────────────────────────────────────────────
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: DSColors.lightPrimary,
          onPrimary: DSColors.lightOnPrimary,
          secondaryContainer: DSColors.lightSecondaryContainer,
          onSecondaryContainer: DSColors.lightOnSecondaryContainer,
          surface: DSColors.lightSurface,
          onSurface: DSColors.lightOnSurface,
          onSurfaceVariant: DSColors.lightOnSurfaceVariant,
          surfaceContainer: DSColors.lightSurfaceContainer,
          surfaceContainerLow: DSColors.lightSurfaceContainerLow,
          surfaceContainerHighest: DSColors.lightSurfaceContainerHighest,
          outline: DSColors.lightOutline,
          outlineVariant: DSColors.lightOutlineVariant,
          error: DSColors.lightError,
          onError: DSColors.lightOnError,
        ),
        inputDecorationTheme: _inputDecorationTheme(
          fillColor: DSColors.lightSurfaceContainerLow,
          borderColor: DSColors.lightOutlineVariant,
          focusedBorderColor: DSColors.lightPrimary,
          labelColor: DSColors.lightOnSurfaceVariant,
          errorColor: DSColors.lightError,
        ),
        elevatedButtonTheme: _elevatedButtonTheme(
          backgroundColor: DSColors.lightPrimary,
          foregroundColor: DSColors.lightOnPrimary,
          disabledBackgroundColor: DSColors.lightSurfaceContainerHighest,
          disabledForegroundColor: DSColors.lightOutline,
        ),
        outlinedButtonTheme: _outlinedButtonTheme(
          borderColor: DSColors.lightPrimary,
          foregroundColor: DSColors.lightPrimary,
        ),
        textButtonTheme: _textButtonTheme(
          foregroundColor: DSColors.lightPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: DSColors.lightSurfaceContainerLow,
          foregroundColor: DSColors.lightOnSurface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        scaffoldBackgroundColor: DSColors.lightSurface,
        dividerTheme: const DividerThemeData(
          color: DSColors.lightOutlineVariant,
          thickness: 1,
        ),
      );

  // ──────────────────────────────────────────────────────
  //  Dark Theme
  // ──────────────────────────────────────────────────────
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: DSColors.darkPrimary,
          onPrimary: DSColors.darkOnPrimary,
          secondaryContainer: DSColors.darkSecondaryContainer,
          onSecondaryContainer: DSColors.darkOnSecondaryContainer,
          surface: DSColors.darkSurface,
          onSurface: DSColors.darkOnSurface,
          onSurfaceVariant: DSColors.darkOnSurfaceVariant,
          surfaceContainer: DSColors.darkSurfaceContainer,
          surfaceContainerLow: DSColors.darkSurfaceContainerLow,
          surfaceContainerHighest: DSColors.darkSurfaceContainerHighest,
          outline: DSColors.darkOutline,
          outlineVariant: DSColors.darkOutlineVariant,
          error: DSColors.darkError,
          onError: DSColors.darkOnError,
        ),
        inputDecorationTheme: _inputDecorationTheme(
          fillColor: DSColors.darkSurfaceContainerLow,
          borderColor: DSColors.darkOutlineVariant,
          focusedBorderColor: DSColors.darkPrimary,
          labelColor: DSColors.darkOnSurfaceVariant,
          errorColor: DSColors.darkError,
        ),
        elevatedButtonTheme: _elevatedButtonTheme(
          backgroundColor: DSColors.darkPrimary,
          foregroundColor: DSColors.darkOnPrimary,
          disabledBackgroundColor: DSColors.darkSurfaceContainerHighest,
          disabledForegroundColor: DSColors.darkOutline,
        ),
        outlinedButtonTheme: _outlinedButtonTheme(
          borderColor: DSColors.darkPrimary,
          foregroundColor: DSColors.darkPrimary,
        ),
        textButtonTheme: _textButtonTheme(
          foregroundColor: DSColors.darkPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: DSColors.darkSurfaceContainerLow,
          foregroundColor: DSColors.darkOnSurface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        scaffoldBackgroundColor: DSColors.darkSurface,
        dividerTheme: const DividerThemeData(
          color: DSColors.darkOutlineVariant,
          thickness: 1,
        ),
      );

  // ──────────────────────────────────────────────────────
  //  Helpers privados
  // ──────────────────────────────────────────────────────
  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color borderColor,
    required Color focusedBorderColor,
    required Color labelColor,
    required Color errorColor,
  }) {
    const radius = BorderRadius.all(
      Radius.circular(DSBorderRadio.inputBorderRadiusPx),
    );
    const contentPadding = EdgeInsets.symmetric(
      horizontal: DSSpacings.inputHorizontalPx,
      vertical: DSSpacings.inputVerticalPx,
    );

    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      contentPadding: contentPadding,
      constraints: const BoxConstraints(minHeight: DSSizes.inputHeightPx),
      labelStyle: TextStyle(color: labelColor),
      floatingLabelStyle: TextStyle(color: focusedBorderColor),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: focusedBorderColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: errorColor, width: 2),
      ),
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme({
    required Color backgroundColor,
    required Color foregroundColor,
    required Color disabledBackgroundColor,
    required Color disabledForegroundColor,
  }) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        disabledBackgroundColor: disabledBackgroundColor,
        disabledForegroundColor: disabledForegroundColor,
        minimumSize: const Size.fromHeight(DSSizes.buttonHeightPx),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(DSBorderRadio.buttonBorderRadiusPx),
          ),
        ),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme({
    required Color borderColor,
    required Color foregroundColor,
  }) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: foregroundColor,
        minimumSize: const Size.fromHeight(DSSizes.buttonHeightPx),
        side: BorderSide(color: borderColor),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(DSBorderRadio.buttonBorderRadiusPx),
          ),
        ),
      ),
    );
  }

  static TextButtonThemeData _textButtonTheme({
    required Color foregroundColor,
  }) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: foregroundColor,
      ),
    );
  }
}
