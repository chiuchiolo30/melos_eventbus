
import '../atoms/ds_error_text.dart';
import '../tokens/border_radio.dart';
import '../tokens/durations.dart';
import '../tokens/sizes.dart';
import '../tokens/spacings.dart';
import '../utils/responsive.dart';
import 'package:flutter/material.dart';

class DSInput extends StatefulWidget {
  const DSInput({
    super.key,
    this.controller,
    this.initialValue,
    this.hint,
    this.label,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.maxLength,
    this.obscureText = false,
    this.onChanged,
    this.validator,
    this.displayError = false,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? hint;
  final String? label;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int maxLines;
  final int? maxLength;
  final bool obscureText;
  final bool displayError;
  final bool? enabled;

  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;

  @override
  State<DSInput> createState() => _DSInputState();
}

class _DSInputState extends State<DSInput> {
  late bool _obscure;
  late TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
    _ctrl =
        widget.controller ?? TextEditingController(text: widget.initialValue);
  }

  void _onObscureText() => setState(() => _obscure = !_obscure);

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);
    final theme = Theme.of(context);
    final borderRadius =
        BorderRadius.circular(r.dp(DSBorderRadio.inputBorderRadiusDp));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(r.dp(DSBorderRadio.inputBorderRadiusDp)),
          child: ColoredBox(
            color: theme.colorScheme.surfaceContainerHighest,
            child: SizedBox(
              height: r.dp(DSSizes.inputHeightDp),
              child: TextFormField(
                enabled: widget.enabled,
                controller: _ctrl,
                onChanged: widget.onChanged,
                validator: widget.validator,
                obscureText: _obscure,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                maxLines: widget.maxLines,
                maxLength: widget.maxLength,
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: TextStyle(color: theme.colorScheme.onSurface),
                  // hintStyle: theme.textTheme.bodyMedium!.copyWith(
                  //   color: theme.colorScheme.onSurface,
                  // ),
                  contentPadding: EdgeInsets.all(
                    r.dp(DSSpacings.inputAllDp),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: borderRadius,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: theme.colorScheme.primary),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: theme.colorScheme.error),
                  ),
                  suffixIcon: widget.obscureText
                      ? IconButton(
                          icon: AnimatedSwitcher(
                            duration: DSDurations.inputToggle,
                            transitionBuilder: (child, animation) {
                              return ScaleTransition(
                                scale: animation,
                                child: child,
                              );
                            },
                            child: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              key: ValueKey(_obscure),
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          onPressed: _onObscureText,
                        )
                      : null,
                ),
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
        ),
        if (widget.displayError && widget.errorText != null)
          DSErrorText(errorText: widget.errorText!),
      ],
    );
  }
}
