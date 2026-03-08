import 'dart:async';

import 'package:design_system/utils/app_config.dart';
import 'package:design_system/utils/app_theme.dart';
import 'package:domain/domain.dart';

import 'package:flutter/material.dart';
import 'package:login/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DSAppConfig.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StreamSubscription<AuthenticatedUserEvent> _authSubscription;
  late StreamSubscription<LogoutEvent> _logoutSubscription;
  late StreamSubscription<SessionExpiredEvent> _sessionExpiredSubscription;
  late StreamSubscription<ErrorEvent> _errorSubscription;
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();

    _authSubscription = globalEventBus.on<AuthenticatedUserEvent>().listen((
      event,
    ) {
      print('Usuario autenticado: ${event.usuario}');

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        final context = _navigatorKey.currentContext;
        if (context != null) {
          showDialog(
            context: context,
            builder: (dialogContext) => AlertDialog(
              title: const Text('¡Bienvenido a Inventory App!'),
              content: Text('Usuario autenticado: ${event.usuario}'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
      });
    });

    _logoutSubscription = globalEventBus.on<LogoutEvent>().listen((event) {
      print('[🚪 LOGOUT] Usuario: ${event.usuario}');

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        final context = _navigatorKey.currentContext;
        if (context != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${event.usuario} cerró sesión'),
              backgroundColor: Colors.blue,
            ),
          );
        }
      });
    });

    _sessionExpiredSubscription = globalEventBus
        .on<SessionExpiredEvent>()
        .listen((event) {
          print('[⏰ SESSION EXPIRED] ${event.reason}');

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            final context = _navigatorKey.currentContext;
            if (context != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('⚠️ Sesión expirada: ${event.reason}'),
                  backgroundColor: Colors.blueGrey,
                  duration: const Duration(seconds: 4),
                ),
              );
            }
          });
        });

    _errorSubscription = globalEventBus.on<ErrorEvent>().listen((event) {
      print('[❌ ERROR] ${event.message}');

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        final context = _navigatorKey.currentContext;
        if (context != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ ${event.message}'),
              backgroundColor: Colors.blueGrey,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    _logoutSubscription.cancel();
    _sessionExpiredSubscription.cancel();
    _errorSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      darkTheme: AppTheme.dark,
      theme: AppTheme.light,
      home: const LoginPage(),
    );
  }
}
