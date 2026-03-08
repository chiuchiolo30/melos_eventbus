import '../atoms/ds_button_loader.dart';
import 'package:flutter/material.dart';

const _key_button = 'ds_key_button';

class DSButton extends StatelessWidget {
  const DSButton({
    super.key,
    required this.isInProgress,
    required this.isValid,
    this.onPressed,
    required this.title,
  });

  final bool isInProgress;
  final bool isValid;
  final String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      key: key,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isInProgress) const DSButtonLoader(),
        if (!isInProgress)
          Expanded(
            child: ElevatedButton(
              key: const Key(_key_button),
              onPressed: isValid ? onPressed : null,
              child: Text(title),
            ),
          ),
      ],
    );
  }
}
