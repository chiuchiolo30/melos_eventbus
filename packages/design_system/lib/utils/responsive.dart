import 'dart:math' as math;

import '../tokens/breakpoints.dart';
import 'package:flutter/material.dart' show BuildContext, MediaQuery, Size;

class DSResponsive {
  DSResponsive._(Size size)
    : _width = size.width,
      _height = size.height,
      _diagonal = math.sqrt(math.pow(size.width, 2) + math.pow(size.height, 2));

  factory DSResponsive.of(BuildContext context) {
    final size = MediaQuery.of(context).size;
    if (_instance == null ||
        _instance!._width != size.width ||
        _instance!._height != size.height) {
      _instance = DSResponsive._(size);
    }
    return _instance!;
  }
  final double _width;
  final double _height;
  final double _diagonal;

  double get width => _width;
  double get height => _height;
  double get diagonal => _diagonal;

  static DSResponsive? _instance;

  double wp(double percent) => _width * (percent / 100);
  double hp(double percent) => _height * (percent / 100);
  double dp(double percent) => _diagonal * (percent / 100);
  double dpFromPx(double px) => (px / _diagonal) * 100;

  bool get isMobile => _width < DSBreakpoints.tablet;
  bool get isTablet =>
      _width >= DSBreakpoints.tablet && _width < DSBreakpoints.desktop;
  bool get isDesktop => _width >= DSBreakpoints.desktop;
}
