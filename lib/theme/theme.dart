import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff005a1d),
      surfaceTint: Color(0xff006e25),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff007528),
      onPrimaryContainer: Color(0xff95f99a),
      secondary: Color(0xff436743),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffc1eabd),
      onSecondaryContainer: Color(0xff476b47),
      tertiary: Color(0xff0049a2),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff2461c3),
      onTertiaryContainer: Color(0xffd8e2ff),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfff6fbf0),
      onSurface: Color(0xff171d17),
      onSurfaceVariant: Color(0xff3f4a3d),
      outline: Color(0xff6f7a6c),
      outlineVariant: Color(0xffbecaba),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2c322b),
      inversePrimary: Color(0xff7adc81),
      primaryFixed: Color(0xff95f99a),
      onPrimaryFixed: Color(0xff002106),
      primaryFixedDim: Color(0xff7adc81),
      onPrimaryFixedVariant: Color(0xff00531a),
      secondaryFixed: Color(0xffc4edc0),
      onSecondaryFixed: Color(0xff002106),
      secondaryFixedDim: Color(0xffa9d1a5),
      onSecondaryFixedVariant: Color(0xff2c4e2d),
      tertiaryFixed: Color(0xffd8e2ff),
      onTertiaryFixed: Color(0xff001a43),
      tertiaryFixedDim: Color(0xffaec6ff),
      onTertiaryFixedVariant: Color(0xff004397),
      surfaceDim: Color(0xffd6dcd1),
      surfaceBright: Color(0xfff6fbf0),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff0f5eb),
      surfaceContainer: Color(0xffeaf0e5),
      surfaceContainerHigh: Color(0xffe4eadf),
      surfaceContainerHighest: Color(0xffdfe4da),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  static ColorScheme lightMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff004012),
      surfaceTint: Color(0xff006e25),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff007528),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff1b3d1e),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff517651),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff003376),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff2461c3),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff740006),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffcf2c27),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfff6fbf0),
      onSurface: Color(0xff0d130d),
      onSurfaceVariant: Color(0xff2f392d),
      outline: Color(0xff4b5549),
      outlineVariant: Color(0xff657063),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2c322b),
      inversePrimary: Color(0xff7adc81),
      primaryFixed: Color(0xff147e30),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff006320),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff517651),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff3a5d3a),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff306acc),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff0050b2),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffc3c8be),
      surfaceBright: Color(0xfff6fbf0),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff0f5eb),
      surfaceContainer: Color(0xffe4eadf),
      surfaceContainerHigh: Color(0xffd9dfd4),
      surfaceContainerHighest: Color(0xffced3c9),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme());
  }

  static ColorScheme lightHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff00340d),
      surfaceTint: Color(0xff006e25),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xff00561b),
      onPrimaryContainer: Color(0xffffffff),
      secondary: Color(0xff103315),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xff2e512f),
      onSecondaryContainer: Color(0xffffffff),
      tertiary: Color(0xff002a63),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xff00459b),
      onTertiaryContainer: Color(0xffffffff),
      error: Color(0xff600004),
      onError: Color(0xffffffff),
      errorContainer: Color(0xff98000a),
      onErrorContainer: Color(0xffffffff),
      surface: Color(0xfff6fbf0),
      onSurface: Color(0xff000000),
      onSurfaceVariant: Color(0xff000000),
      outline: Color(0xff252f24),
      outlineVariant: Color(0xff414c40),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff2c322b),
      inversePrimary: Color(0xff7adc81),
      primaryFixed: Color(0xff00561b),
      onPrimaryFixed: Color(0xffffffff),
      primaryFixedDim: Color(0xff003c10),
      onPrimaryFixedVariant: Color(0xffffffff),
      secondaryFixed: Color(0xff2e512f),
      onSecondaryFixed: Color(0xffffffff),
      secondaryFixedDim: Color(0xff173a1b),
      onSecondaryFixedVariant: Color(0xffffffff),
      tertiaryFixed: Color(0xff00459b),
      onTertiaryFixed: Color(0xffffffff),
      tertiaryFixedDim: Color(0xff003070),
      onTertiaryFixedVariant: Color(0xffffffff),
      surfaceDim: Color(0xffb5bab1),
      surfaceBright: Color(0xfff6fbf0),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xffedf3e8),
      surfaceContainer: Color(0xffdfe4da),
      surfaceContainerHigh: Color(0xffd1d6cc),
      surfaceContainerHighest: Color(0xffc3c8be),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme());
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xff7adc81),
      surfaceTint: Color(0xff7adc81),
      onPrimary: Color(0xff00390f),
      primaryContainer: Color(0xff007528),
      onPrimaryContainer: Color(0xff95f99a),
      secondary: Color(0xffa9d1a5),
      onSecondary: Color(0xff153719),
      secondaryContainer: Color(0xff2e512f),
      onSecondaryContainer: Color(0xff9bc398),
      tertiary: Color(0xffaec6ff),
      onTertiary: Color(0xff002e6b),
      tertiaryContainer: Color(0xff2461c3),
      onTertiaryContainer: Color(0xffd8e2ff),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff0f150f),
      onSurface: Color(0xffdfe4da),
      onSurfaceVariant: Color(0xffbecaba),
      outline: Color(0xff899485),
      outlineVariant: Color(0xff3f4a3d),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffdfe4da),
      inversePrimary: Color(0xff006e25),
      primaryFixed: Color(0xff95f99a),
      onPrimaryFixed: Color(0xff002106),
      primaryFixedDim: Color(0xff7adc81),
      onPrimaryFixedVariant: Color(0xff00531a),
      secondaryFixed: Color(0xffc4edc0),
      onSecondaryFixed: Color(0xff002106),
      secondaryFixedDim: Color(0xffa9d1a5),
      onSecondaryFixedVariant: Color(0xff2c4e2d),
      tertiaryFixed: Color(0xffd8e2ff),
      onTertiaryFixed: Color(0xff001a43),
      tertiaryFixedDim: Color(0xffaec6ff),
      onTertiaryFixedVariant: Color(0xff004397),
      surfaceDim: Color(0xff0f150f),
      surfaceBright: Color(0xff353b33),
      surfaceContainerLowest: Color(0xff0a100a),
      surfaceContainerLow: Color(0xff171d17),
      surfaceContainer: Color(0xff1b211b),
      surfaceContainerHigh: Color(0xff262b25),
      surfaceContainerHighest: Color(0xff31362f),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  static ColorScheme darkMediumContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xff8ff295),
      surfaceTint: Color(0xff7adc81),
      onPrimary: Color(0xff002d0a),
      primaryContainer: Color(0xff43a350),
      onPrimaryContainer: Color(0xff000000),
      secondary: Color(0xffbee7ba),
      onSecondary: Color(0xff082c0f),
      secondaryContainer: Color(0xff749a72),
      onSecondaryContainer: Color(0xff000000),
      tertiary: Color(0xffcfdcff),
      onTertiary: Color(0xff002356),
      tertiaryContainer: Color(0xff5a8ef3),
      onTertiaryContainer: Color(0xff000000),
      error: Color(0xffffd2cc),
      onError: Color(0xff540003),
      errorContainer: Color(0xffff5449),
      onErrorContainer: Color(0xff000000),
      surface: Color(0xff0f150f),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffd4e0cf),
      outline: Color(0xffaab5a6),
      outlineVariant: Color(0xff889385),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffdfe4da),
      inversePrimary: Color(0xff00541a),
      primaryFixed: Color(0xff95f99a),
      onPrimaryFixed: Color(0xff001603),
      primaryFixedDim: Color(0xff7adc81),
      onPrimaryFixedVariant: Color(0xff004012),
      secondaryFixed: Color(0xffc4edc0),
      onSecondaryFixed: Color(0xff001603),
      secondaryFixedDim: Color(0xffa9d1a5),
      onSecondaryFixedVariant: Color(0xff1b3d1e),
      tertiaryFixed: Color(0xffd8e2ff),
      onTertiaryFixed: Color(0xff00102e),
      tertiaryFixedDim: Color(0xffaec6ff),
      onTertiaryFixedVariant: Color(0xff003376),
      surfaceDim: Color(0xff0f150f),
      surfaceBright: Color(0xff40463f),
      surfaceContainerLowest: Color(0xff040804),
      surfaceContainerLow: Color(0xff191f19),
      surfaceContainer: Color(0xff242923),
      surfaceContainerHigh: Color(0xff2e342d),
      surfaceContainerHighest: Color(0xff393f38),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme());
  }

  static ColorScheme darkHighContrastScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffc3ffc0),
      surfaceTint: Color(0xff7adc81),
      onPrimary: Color(0xff000000),
      primaryContainer: Color(0xff76d87d),
      onPrimaryContainer: Color(0xff000f02),
      secondary: Color(0xffd1fbcd),
      onSecondary: Color(0xff000000),
      secondaryContainer: Color(0xffa5cda2),
      onSecondaryContainer: Color(0xff000f02),
      tertiary: Color(0xffecefff),
      onTertiary: Color(0xff000000),
      tertiaryContainer: Color(0xffa8c2ff),
      onTertiaryContainer: Color(0xff000a23),
      error: Color(0xffffece9),
      onError: Color(0xff000000),
      errorContainer: Color(0xffffaea4),
      onErrorContainer: Color(0xff220001),
      surface: Color(0xff0f150f),
      onSurface: Color(0xffffffff),
      onSurfaceVariant: Color(0xffffffff),
      outline: Color(0xffe8f3e2),
      outlineVariant: Color(0xffbac6b6),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffdfe4da),
      inversePrimary: Color(0xff00541a),
      primaryFixed: Color(0xff95f99a),
      onPrimaryFixed: Color(0xff000000),
      primaryFixedDim: Color(0xff7adc81),
      onPrimaryFixedVariant: Color(0xff001603),
      secondaryFixed: Color(0xffc4edc0),
      onSecondaryFixed: Color(0xff000000),
      secondaryFixedDim: Color(0xffa9d1a5),
      onSecondaryFixedVariant: Color(0xff001603),
      tertiaryFixed: Color(0xffd8e2ff),
      onTertiaryFixed: Color(0xff000000),
      tertiaryFixedDim: Color(0xffaec6ff),
      onTertiaryFixedVariant: Color(0xff00102e),
      surfaceDim: Color(0xff0f150f),
      surfaceBright: Color(0xff4c524a),
      surfaceContainerLowest: Color(0xff000000),
      surfaceContainerLow: Color(0xff1b211b),
      surfaceContainer: Color(0xff2c322b),
      surfaceContainerHigh: Color(0xff373d36),
      surfaceContainerHighest: Color(0xff434841),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
        TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
      },
    ),
  );

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
