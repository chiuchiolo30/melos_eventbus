# Domain Events en Flutter - Monorepo con Melos

Este proyecto demuestra la implementación de **Domain Events** en un monorepo de Flutter utilizando **Melos** para gestión de múltiples packages.

> 📝 **Artículo relacionado:** [Domain Events en Flutter: Comunicación Desacoplada en Monorepos](https://medium.com/@edgardochiuchiolo)

## 📁 Estructura del Proyecto

```
melos_eventbus/
├── apps/                              # Aplicaciones independientes
│   ├── menu_app/                      # App de menú (consumidor)
│   └── inventory_app/                 # App de inventario (consumidor)
├── packages/                          # Código base compartido
│   └── domain/
│       ├── events/                    # Eventos de dominio
│       │   ├── event_bus.dart         # EventBus (pub/sub)
│       │   ├── authenticated_user.event.dart
│       │   ├── logout.event.dart
│       │   ├── session_expired.event.dart
│       │   └── error.event.dart
│       ├── interfaces/
│       │   └── domain_event.interface.dart
│       └── domain.dart                # Barrel export
└── features/                          # Features reutilizables
    └── login/                         # Feature de autenticación
        └── pages/
            └── login.page.dart        # UI + Publicación de eventos
```

## 🎯 ¿Qué son los Domain Events?

Los **Domain Events** son un patrón arquitectural que permite la comunicación desacoplada entre diferentes partes de una aplicación. En lugar de que los componentes se conozcan directamente, se comunican mediante eventos.

### Ventajas

✅ **Desacoplamiento total**: Features no conocen a las apps  
✅ **Reusabilidad**: Un feature puede usarse en múltiples apps  
✅ **Testabilidad**: Fácil de mockear y testear  
✅ **Escalabilidad**: Agregar nuevos listeners sin modificar publicadores  
✅ **Mantenibilidad**: Cambios localizados, bajo impacto  

## 🚀 Eventos Implementados

### 🔐 Eventos de Autenticación

#### `AuthenticatedUserEvent`
```dart
AuthenticatedUserEvent(
  'usuario123',
  token: 'jwt_token_here',
  metadata: {'loginMethod': 'password'},
)
```
- Usuario autenticado exitosamente
- Incluye: usuario, token, loginTime, metadata

#### `LogoutEvent`
```dart
LogoutEvent('usuario123', reason: 'Usuario cerró sesión manualmente')
```
- Usuario cerró sesión
- Incluye: usuario, razón opcional

#### `SessionExpiredEvent`
```dart
SessionExpiredEvent('La sesión expiró por inactividad')
```
- Sesión expirada
- Incluye: razón, timestamp

### ❌ Eventos de Error

#### `ErrorEvent` (Base abstracta)
Clase base para todos los errores del dominio

#### `NetworkErrorEvent`
```dart
NetworkErrorEvent(
  'Error de conexión',
  statusCode: 500,
  endpoint: '/api/auth',
)
```

#### `UnauthorizedErrorEvent`
```dart
UnauthorizedErrorEvent('Token inválido')
```

#### `ApplicationErrorEvent`
```dart
ApplicationErrorEvent(
  'Error inesperado',
  originalError: exception,
  stackTrace: stackTrace,
)
```

## 🛠️ Cómo Funciona

### 1. Publicar un Evento (desde features)

```dart
import 'package:domain/domain.dart';

// Publicar evento de autenticación
globalEventBus.publish(
  AuthenticatedUserEvent(
    'juan',
    token: 'abc123',
  ),
);

// Publicar evento de logout
globalEventBus.publish(
  LogoutEvent('juan', reason: 'manual'),
);
```

### 2. Escuchar Eventos (en apps)

```dart
import 'package:domain/domain.dart';

class _MyAppState extends State<MyApp> {
  late StreamSubscription<AuthenticatedUserEvent> _authSubscription;
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    
    // Escuchar evento de autenticación
    _authSubscription = globalEventBus.on<AuthenticatedUserEvent>().listen((event) {
      print('Usuario: ${event.usuario}');
      
      // ⚠️ Importante: Usar WidgetsBinding para evitar async gaps
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        
        final context = _navigatorKey.currentContext;
        if (context != null) {
          // Mostrar diálogo, navegar, etc.
          showDialog(...);
        }
      });
    });
  }

  @override
  void dispose() {
    // ⚠️ Importante: Cancelar suscripciones para evitar memory leaks
    _authSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,  // ⚠️ Importante para acceder al contexto correcto
      home: LoginPage(),
    );
  }
}
```

### 3. Patrones Importantes

#### ✅ Uso de GlobalKey para contexto correcto
```dart
final _navigatorKey = GlobalKey<NavigatorState>();

MaterialApp(
  navigatorKey: _navigatorKey,
  ...
)

// Luego en el listener
final context = _navigatorKey.currentContext;
```

#### ✅ WidgetsBinding para evitar async gaps
```dart
WidgetsBinding.instance.addPostFrameCallback((_) {
  if (!mounted) return;
  // Usar context aquí
});
```

#### ✅ Cancelar suscripciones en dispose()
```dart
@override
void dispose() {
  _authSubscription.cancel();
  _logoutSubscription.cancel();
  super.dispose();
}
```

## 💻 Instalación y Ejecución

### Prerrequisitos

- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.10.0)
- Melos instalado globalmente:
  ```bash
  dart pub global activate melos
  ```

### Instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/chiuchiolo30/melos_eventbus.git
   cd melos_eventbus
   ```

2. **Bootstrap del monorepo**
   ```bash
   melos bootstrap
   ```
   Esto ejecutará `flutter pub get` en todos los packages y apps.

### Ejecutar las Apps

#### Menu App
```bash
cd apps/menu_app
flutter run
```

#### Inventory App
```bash
cd apps/inventory_app
flutter run
```

## 🧪 Probar el Sistema de Eventos

1. **Ingresar usuario y contraseña**
   - Se publica `AuthenticatedUserEvent`
   - Ambas apps muestran un mensaje de bienvenida (diferente en cada una)

2. **Cerrar sesión**
   - Se publica `LogoutEvent`
   - Las apps muestran un SnackBar

3. **Simular sesión expirada**
   - Se publica `SessionExpiredEvent`
   - Las apps muestran un diálogo/snackbar de advertencia

4. **Simular error de red**
   - Se publica `NetworkErrorEvent`
   - Las apps muestran un SnackBar de error

## 🔑 Características Destacadas

### 🎭 Diferentes Apps, Diferentes Comportamientos

- **menu_app**: Muestra diálogos detallados con información del usuario
- **inventory_app**: Usa SnackBars simples para la mayoría de eventos

Esto demuestra que el **mismo evento** puede ser manejado de **diferentes maneras** según las necesidades de cada app.

### 🏗️ Jerarquía de Eventos

```dart
DomainEvent (interface)
    ├── AuthenticatedUserEvent
    ├── LogoutEvent
    ├── SessionExpiredEvent
    └── ErrorEvent (abstract)
            ├── NetworkErrorEvent
            ├── UnauthorizedErrorEvent
            └── ApplicationErrorEvent
```

Puedes escuchar eventos específicos o la clase base:

```dart
// Escuchar solo errores de red
globalEventBus.on<NetworkErrorEvent>().listen(...);

// Escuchar TODOS los errores
globalEventBus.on<ErrorEvent>().listen(...);
```

## 📚 Comandos de Melos

```bash
# Bootstrap del proyecto
melos bootstrap

# Ejecutar comando en todos los packages
melos exec -- flutter analyze

# Limpiar todos los packages
melos clean

# Ver dependencias
melos list
```

## 🎓 Aprendizajes Clave

1. **Domain Events desacoplan completamente** features de apps
2. **GlobalKey + WidgetsBinding** resuelven problemas de contexto en listeners
3. **Siempre cancelar suscripciones** en dispose() para evitar memory leaks
4. **Type safety con generics** (`on<T>()`) hace el código más seguro
5. **Múltiples apps pueden compartir el mismo feature** sin modificaciones

## 🐛 Problemas Comunes y Soluciones

### ❌ Error: "No MaterialLocalizations found"
**Solución:** Usar `GlobalKey<NavigatorState>` y obtener el contexto desde ahí:
```dart
final context = _navigatorKey.currentContext;
```

### ❌ Warning: "Don't use BuildContext across async gaps"
**Solución:** Usar `WidgetsBinding.instance.addPostFrameCallback` y verificar `mounted`:
```dart
WidgetsBinding.instance.addPostFrameCallback((_) {
  if (!mounted) return;
  // usar context aquí
});
```

### ❌ Memory Leaks
**Solución:** Cancelar todas las suscripciones en `dispose()`:
```dart
@override
void dispose() {
  _subscription.cancel();
  super.dispose();
}
```

## 🔗 Enlaces

- [Artículo Original - Arquitectura Limpia](https://medium.com/@edgardochiuchiolo/arquitectura-limpia-en-flutter-construyendo-un-monorepo-escalable-con-domain-events-13aab34f4558)
- [Melos Documentation](https://pub.dev/packages/melos)
- [Clean Architecture - Robert C. Martin](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👨‍💻 Autor

**Edgardo Chiuchiolo**  
Senior Flutter Developer

[![Medium](https://img.shields.io/badge/Medium-12100E?style=flat&logo=medium&logoColor=white)](https://medium.com/@edgardochiuchiolo)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=flat&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/edgardo-chiuchiolo/)
[![GitHub followers](https://img.shields.io/github/followers/chiuchiolo30?label=Follow&style=flat&logo=github)](https://github.com/chiuchiolo30)

---

⭐ Si te gustó este proyecto, dale una estrella en GitHub y compártelo con otros desarrolladores Flutter!
