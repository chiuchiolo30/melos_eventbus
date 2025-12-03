import 'package:domain/interfaces/domain_event.interface.dart';

/// Evento base para todos los errores del dominio
abstract class ErrorEvent extends DomainEvent {
  final String message;
  final String? code;
  final DateTime timestamp;

  ErrorEvent(this.message, {this.code, DateTime? timestamp})
      : timestamp = timestamp ?? DateTime.now();
}

/// Error de red/conectividad
class NetworkErrorEvent extends ErrorEvent {
  final int? statusCode;
  final String? endpoint;

  NetworkErrorEvent(
    String message, {
    this.statusCode,
    this.endpoint,
    String? code,
  }) : super(message, code: code);
}

/// Error de autorización
class UnauthorizedErrorEvent extends ErrorEvent {
  UnauthorizedErrorEvent([String? message])
      : super(message ?? 'No autorizado', code: 'UNAUTHORIZED');
}

/// Error genérico de la aplicación
class ApplicationErrorEvent extends ErrorEvent {
  final dynamic originalError;
  final StackTrace? stackTrace;

  ApplicationErrorEvent(
    String message, {
    this.originalError,
    this.stackTrace,
    String? code,
  }) : super(message, code: code);
}
