import 'package:flutter/material.dart';

class DSButtonLoader extends StatelessWidget {
  const DSButtonLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return CircularProgressIndicator(
      color: t.colorScheme.primary,
    );
  }
}
