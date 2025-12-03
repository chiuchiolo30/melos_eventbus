import 'package:domain/interfaces/domain_event.interface.dart';

class AuthenticatedUserEvent extends DomainEvent {
  final String usuario;
  final String? token;
  final DateTime loginTime;
  final Map<String, dynamic>? metadata;

  AuthenticatedUserEvent(
    this.usuario, {
    this.token,
    DateTime? loginTime,
    this.metadata,
  }) : loginTime = loginTime ?? DateTime.now();
}
