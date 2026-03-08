import 'package:flutter/material.dart';

import '../tokens/spacings.dart';
import '../utils/responsive.dart';

class DSDividerText extends StatelessWidget {
  const DSDividerText({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Divider(color: theme.colorScheme.outlineVariant),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: r.dp(DSSpacings.dividerPaddingDp),
          ),
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: theme.colorScheme.outlineVariant),
        ),
      ],
    );
  }
}
