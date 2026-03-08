import 'package:design_system/templates/auth_template.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with WidgetsBindingObserver {
  String _username = '';
  String _password = '';
  bool _isInProgress = false;
  bool _isKeyboardVisible = false;

  bool get _isValid => _username.isNotEmpty && _password.isNotEmpty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final bottom = WidgetsBinding
        .instance.platformDispatcher.implicitView!.viewInsets.bottom;
    final visible = bottom > 0;
    if (visible != _isKeyboardVisible) {
      setState(() => _isKeyboardVisible = visible);
    }
  }

  void _onUsernameChanged(String value) {
    setState(() => _username = value.trim());
  }

  void _onPasswordChanged(String value) {
    setState(() => _password = value.trim());
  }

  Future<void> _onLogin() async {
    if (!_isValid || _isInProgress) return;

    setState(() => _isInProgress = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isInProgress = false);

    final token = 'token_${DateTime.now().millisecondsSinceEpoch}';
    globalEventBus.publish(
      AuthenticatedUserEvent(
        _username,
        token: token,
        metadata: {
          'loginMethod': 'password',
          'deviceInfo': 'Flutter Web/Mobile',
        },
      ),
    );
  }

  void _onGuest() {}

  @override
  Widget build(BuildContext context) {
    return AuthTemplate(
      onLogin: _onLogin,
      onGuest: _onGuest,
      onUsernameChanged: _onUsernameChanged,
      onPasswordChanged: _onPasswordChanged,
      isValid: _isValid,
      isInProgress: _isInProgress,
      passwordDisplayError: false,
      isKeyboardVisible: _isKeyboardVisible,
    );
  }
}
