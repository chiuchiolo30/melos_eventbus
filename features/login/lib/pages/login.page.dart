
import 'package:flutter/material.dart';
import 'package:domain/domain.dart'; 
const double kPagePadding = 40.0;
const double kCardPadding = 30.0;
const double kCardRadius = 5.0;
const double kElementRadius = 2.0;
const double kElementPadding = 15.0;
const double kSpacingLarge = 30.0;
const double kSpacingMedium = 20.0;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isAuthenticated = false;
  String? _currentUser;

  @override
  void dispose() {
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleIngresar() {
    final usuario = _usuarioController.text.trim();
    final password = _passwordController.text.trim();

    if (usuario.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa usuario y contraseña'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final token = 'token_${DateTime.now().millisecondsSinceEpoch}';
    globalEventBus.publish(
      AuthenticatedUserEvent(
        usuario,
        token: token,
        metadata: {
          'loginMethod': 'password',
          'deviceInfo': 'Flutter Web/Mobile',
        },
      ),
    );

    setState(() {
      _isAuthenticated = true;
      _currentUser = usuario;
    });
    
    FocusScope.of(context).unfocus();
  }

  void _handleLogout() {
    if (_currentUser == null) return;

    globalEventBus.publish(
      LogoutEvent(_currentUser!, reason: 'Usuario cerró sesión manualmente'),
    );

    setState(() {
      _isAuthenticated = false;
      _currentUser = null;
      _usuarioController.clear();
      _passwordController.clear();
    });
  }

  void _simulateSessionExpired() {
    globalEventBus.publish(
      SessionExpiredEvent('La sesión expiró por inactividad'),
    );

    setState(() {
      _isAuthenticated = false;
      _currentUser = null;
      _usuarioController.clear();
      _passwordController.clear();
    });
  }

  void _simulateNetworkError() {
    globalEventBus.publish(
      NetworkErrorEvent(
        'Error de conexión con el servidor',
        statusCode: 500,
        endpoint: '/api/auth',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4DD0E1),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const .symmetric(horizontal: kPagePadding),
            child: Container(
              padding: const .all(kCardPadding),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: .circular(kCardRadius),
              ),
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .start,
                children: [
                  const Text(
                    'Ingresa a tu cuenta',
                    style: TextStyle(
                      color: Color(0xFF26C6DA),
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: kSpacingLarge),
                  TextField(
                    controller: _usuarioController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xFFEEEEEE),
                      prefixIcon: const Icon(Icons.person, color: Colors.grey),
                      hintText: 'Usuario',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: .circular(kElementRadius),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const .symmetric(
                        vertical: kElementPadding,
                      ),
                    ),
                  ),
                  const SizedBox(height: kSpacingMedium),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xFFEEEEEE),
                      prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                      hintText: '.........',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: .circular(kElementRadius),
                        borderSide: .none,
                      ),
                      contentPadding: const .symmetric(
                        vertical: kElementPadding,
                      ),
                    ),
                  ),
                  const SizedBox(height: kSpacingLarge),
                  if (!_isAuthenticated)
                    SizedBox(
                      width: .infinity,
                      child: ElevatedButton(
                        onPressed: _handleIngresar,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00E5FF),
                          foregroundColor: Colors.white,
                          padding: const .symmetric(vertical: kElementPadding),
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(kElementRadius),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'INGRESAR',
                          style: TextStyle(fontWeight: .bold, fontSize: 14),
                        ),
                      ),
                    ),
                  if (_isAuthenticated) ...[
                    Container(
                      padding: const .all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: .circular(kElementRadius),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.green),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Autenticado como: $_currentUser',
                              style: const TextStyle(color: Colors.green),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: kSpacingMedium),
                    SizedBox(
                      width: .infinity,
                      child: ElevatedButton(
                        onPressed: _handleLogout,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const .symmetric(vertical: kElementPadding),
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(kElementRadius),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'CERRAR SESIÓN',
                          style: TextStyle(fontWeight: .bold, fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Simular eventos:',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _simulateSessionExpired,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                              padding: const .symmetric(vertical: 12),
                            ),
                            child: const Text(
                              'Sesión Expirada',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _simulateNetworkError,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                              padding: const .symmetric(vertical: 12),
                            ),
                            child: const Text(
                              'Error Red',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
