import 'package:flutter/material.dart';

enum zColorTerm {
  primary,
  secondary,
  grey01,
  grey02,
  grey03,
}

class zTheme {
  final Color primary;
  final Color secondary;
  final Color grey01;
  final Color grey02;
  final Color grey03;

  const zTheme({
    required this.primary,
    required this.secondary,
    required this.grey01,
    required this.grey02,
    required this.grey03,
  });
}

class RGB {
  final Color purple;
  final Color blue;
  final Color green;
  final Color yellow;
  final Color orange;
  final Color red;

  const RGB({
    required this.purple,
    required this.blue,
    required this.green,
    required this.yellow,
    required this.orange,
    required this.red,
  });
}

class zColors {
  zColors._();

  /// ```
  /// primary: black,
  /// secondary: white,
  /// grey01: base grey,
  /// grey02: darker grey,
  /// grey03: background grey,
  /// ```
  static const zTheme dark = zTheme(
    primary: Color.fromRGBO(0, 0, 0, 1),
    secondary: Color.fromRGBO(255, 255, 255, 1),
    grey01: Color.fromRGBO(187, 187, 187, 1),
    grey02: Color.fromRGBO(150, 150, 150, 1),
    grey03: Color.fromRGBO(12, 12, 12, 1),
  );

  /// ```
  /// primary: white,
  /// secondary: black,
  /// grey01: base grey,
  /// grey02: darker grey,
  /// grey03: background grey,
  /// ```
  static const zTheme light = zTheme(
    primary: Color.fromRGBO(255, 255, 255, 1),
    secondary: Color.fromRGBO(0, 0, 0, 1),
    grey01: Color.fromRGBO(68, 68, 68, 1),
    grey02: Color.fromRGBO(105, 105, 105, 1),
    grey03: Color.fromRGBO(243, 243, 243, 1),
  );

  static const RGB rgb = RGB(
    purple: Color.fromRGBO(91, 77, 183, 1),
    blue: Color.fromRGBO(66, 173, 199, 1),
    green: Color.fromRGBO(129, 209, 82, 1),
    yellow: Color.fromRGBO(245, 242, 99, 1),
    orange: Color.fromRGBO(255, 157, 79, 1),
    red: Color.fromRGBO(255, 83, 71, 1),
  );

  static Color zColor(BuildContext context, zColorTerm colorTerm) {
    switch (Theme.of(context).brightness) {
      case Brightness.dark:
        switch (colorTerm) {
          case zColorTerm.primary:
            return zColors.dark.primary;
          case zColorTerm.secondary:
            return zColors.dark.secondary;
          case zColorTerm.grey01:
            return zColors.dark.grey01;
          case zColorTerm.grey02:
            return zColors.dark.grey02;
          case zColorTerm.grey03:
            return zColors.dark.grey03;

          default:
            return Colors.red;
        }
      case Brightness.light:
        switch (colorTerm) {
          case zColorTerm.primary:
            return zColors.light.primary;
          case zColorTerm.secondary:
            return zColors.light.secondary;
          case zColorTerm.grey01:
            return zColors.light.grey01;
          case zColorTerm.grey02:
            return zColors.light.grey02;
          case zColorTerm.grey03:
            return zColors.light.grey03;

          default:
            return Colors.red;
        }

      default:
        return Colors.red;
    }
  }
}
