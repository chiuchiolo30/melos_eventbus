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
      print(
        '[✅ AUTH] Usuario: ${event.usuario}, Token: ${event.token ?? "sin token"}, Hora: ${event.loginTime}',
      );

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        final context = _navigatorKey.currentContext;
        if (context != null) {
          showDialog(
            context: context,
            builder: (dialogContext) => AlertDialog(
              title: const Text('¡Bienvenido a Menu App!'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Usuario: ${event.usuario}'),
                  const SizedBox(height: 8),
                  Text(
                    'Hora de ingreso: ${event.loginTime.hour}:${event.loginTime.minute}',
                  ),
                  if (event.token != null) ...[
                    const SizedBox(height: 8),
                    Text('Token: ${event.token!.substring(0, 10)}...'),
                  ],
                ],
              ),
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
      print(
        '[🚪 LOGOUT] Usuario: ${event.usuario}, Razón: ${event.reason ?? "manual"}',
      );

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        final context = _navigatorKey.currentContext;
        if (context != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Sesión cerrada: ${event.usuario}'),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      });
    });

    _sessionExpiredSubscription = globalEventBus
        .on<SessionExpiredEvent>()
        .listen((event) {
          print('[⏰ SESSION EXPIRED] ${event.reason} a las ${event.expiredAt}');

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            final context = _navigatorKey.currentContext;
            if (context != null) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('⚠️ Sesión Expirada'),
                  content: Text(event.reason),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                      },
                      child: const Text('Volver a Ingresar'),
                    ),
                  ],
                ),
              );
            }
          });
        });

    _errorSubscription = globalEventBus.on<ErrorEvent>().listen((event) {
      print(
        '[❌ ERROR] ${event.message} (${event.code ?? "sin código"}) - ${event.timestamp}',
      );

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        final context = _navigatorKey.currentContext;
        if (context != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(event.message),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 4),
              action: SnackBarAction(
                label: 'Detalles',
                textColor: Colors.white,
                onPressed: () {},
              ),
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
