import 'dart:ui' show Color;

import 'package:flutter/material.dart' show Brightness;
import 'package:flutter_svg/flutter_svg.dart';

import '../tokens/app_colors.dart';

class DSBrightnessColorMapper extends ColorMapper {
  const DSBrightnessColorMapper(this.brightness);

  final Brightness brightness;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    if (color == const Color(0xFFFFFFFF)) {
      return brightness == Brightness.dark
          ? DSColors.darkPrimary
          : DSColors.lightPrimary;
    }
    return color;
  }
}
