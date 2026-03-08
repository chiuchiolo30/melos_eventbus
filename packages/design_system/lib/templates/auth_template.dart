import 'package:flutter/material.dart';

import '../atoms/ds_divider_text.dart';
import '../molecules/ds_button.dart';
import '../molecules/ds_input.dart';
import '../molecules/ds_logo.dart';
import '../tokens/breakpoints.dart';
import '../tokens/spacings.dart';
import '../utils/responsive.dart';

const _keyInputUser = 'auth_template_user_input';
const _keyInputPassword = 'auth_template_password_input';

class AuthTemplate extends StatelessWidget {
  const AuthTemplate({
    super.key,
    required this.onLogin,
    required this.onGuest,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.isValid,
    required this.isInProgress,
    required this.passwordDisplayError,
    required this.isKeyboardVisible,
  });

  final VoidCallback onLogin;
  final VoidCallback onGuest;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final bool isValid;
  final bool isInProgress;
  final bool passwordDisplayError;
  final bool isKeyboardVisible;

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);

    return Scaffold(
      body: SafeArea(
        child: r.isMobile
            ? _AuthMobileLayout(
                onLogin: onLogin,
                onGuest: onGuest,
                onUsernameChanged: onUsernameChanged,
                onPasswordChanged: onPasswordChanged,
                isValid: isValid,
                isInProgress: isInProgress,
                passwordDisplayError: passwordDisplayError,
                isKeyboardVisible: isKeyboardVisible,
              )
            : Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: r.wp(DSSpacings.templateHorizontalDp),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: DSBreakpoints.tablet,
                    ),
                    child: _AuthContent(
                      onLogin: onLogin,
                      onGuest: onGuest,
                      onUsernameChanged: onUsernameChanged,
                      onPasswordChanged: onPasswordChanged,
                      isValid: isValid,
                      isInProgress: isInProgress,
                      passwordDisplayError: passwordDisplayError,
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _AuthMobileLayout extends StatelessWidget {
  const _AuthMobileLayout({
    required this.onLogin,
    required this.onGuest,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.isValid,
    required this.isInProgress,
    required this.passwordDisplayError,
    required this.isKeyboardVisible,
  });

  final VoidCallback onLogin;
  final VoidCallback onGuest;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final bool isValid;
  final bool isInProgress;
  final bool passwordDisplayError;
  final bool isKeyboardVisible;

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: r.wp(DSSpacings.templateHorizontalDp),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          SingleChildScrollView(
            child: _AuthContent(
              onLogin: onLogin,
              onGuest: onGuest,
              onUsernameChanged: onUsernameChanged,
              onPasswordChanged: onPasswordChanged,
              isValid: isValid,
              isInProgress: isInProgress,
              passwordDisplayError: passwordDisplayError,
            ),
          ),
          if (!isKeyboardVisible)
            const Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _AuthFooter(),
            ),
        ],
      ),
    );
  }
}

class _AuthForm extends StatelessWidget {
  const _AuthForm({
    required this.onLogin,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.isValid,
    required this.isInProgress,
    required this.passwordDisplayError,
  });

  final VoidCallback onLogin;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final bool isValid;
  final bool isInProgress;
  final bool passwordDisplayError;

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);
    final t = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        DSInput(
          key: const Key(_keyInputUser),
          hint: 'Usuario',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          onChanged: onUsernameChanged,
        ),
        SizedBox(height: r.dp(DSSpacings.inputGapDp)),
        DSInput(
          key: const Key(_keyInputPassword),
          hint: 'Contraseña',
          obscureText: true,
          errorText: 'Formato de contraseña incorrecto',
          displayError: passwordDisplayError,
          keyboardType: TextInputType.visiblePassword,
          textInputAction: TextInputAction.done,
          onChanged: onPasswordChanged,
        ),
        SizedBox(height: r.dp(DSSpacings.inputGapDp)),
        Row(
          children: [
            Checkbox(
              value: true,
              onChanged: (_) {},
              activeColor: t.colorScheme.primary,
            ),
            Text('Recordar usuario', style: t.textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: r.dp(DSSpacings.inputGapDp)),
        DSButton(
          isInProgress: isInProgress,
          isValid: isValid,
          title: 'Ingresar',
          onPressed: onLogin,
        ),
      ],
    );
  }
}

class _AuthFooter extends StatelessWidget {
  const _AuthFooter();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Text(
      'Powered by Design System',
      textAlign: TextAlign.center,
      style: t.textTheme.bodySmall!.copyWith(
        color: t.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _AuthContent extends StatelessWidget {
  const _AuthContent({
    required this.onLogin,
    required this.onGuest,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.isValid,
    required this.isInProgress,
    required this.passwordDisplayError,
  });

  final VoidCallback onLogin;
  final VoidCallback onGuest;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final bool isValid;
  final bool isInProgress;
  final bool passwordDisplayError;

  @override
  Widget build(BuildContext context) {
    final r = DSResponsive.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: r.dp(DSSpacings.topGapDp)),
        const DSLogo(),
        SizedBox(height: r.dp(DSSpacings.sectionGapDp)),
        _AuthForm(
          onLogin: onLogin,
          onUsernameChanged: onUsernameChanged,
          onPasswordChanged: onPasswordChanged,
          isValid: isValid,
          isInProgress: isInProgress,
          passwordDisplayError: passwordDisplayError,
        ),
        SizedBox(height: r.dp(DSSpacings.sectionGapDp)),
        const DSDividerText(text: 'ó'),
        SizedBox(height: r.dp(DSSpacings.smallGapDp)),
        TextButton(onPressed: onGuest, child: const Text('¿Eres invitado?')),
      ],
    );
  }
}
