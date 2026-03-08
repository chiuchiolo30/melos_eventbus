import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../atoms/ds_brightness_color_mapper.dart';
import '../tokens/sizes.dart';
import '../utils/app_config.dart';
import '../utils/responsive.dart';

class DSLogo extends StatelessWidget {
  const DSLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);
    final brightness = Theme.of(context).brightness;

    return SvgPicture.asset(
      'packages/design_system/assets/logos/${DSAppConfig.appName}.svg',
      colorMapper: DSBrightnessColorMapper(brightness),
      height: r.dp(DSSizes.logoHeightDp),
    );
  }
}