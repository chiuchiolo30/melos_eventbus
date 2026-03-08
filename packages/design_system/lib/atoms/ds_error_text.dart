import 'package:flutter/material.dart';

class DSErrorText extends StatelessWidget {
  const DSErrorText({
    super.key,
    required this.errorText,
  });

  final String errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      errorText,
      style: theme.textTheme.bodyMedium!.copyWith(
        color: theme.colorScheme.error,
      ),
    );
  }
}
