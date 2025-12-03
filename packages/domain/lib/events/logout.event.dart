import 'package:domain/interfaces/domain_event.interface.dart';

class LogoutEvent extends DomainEvent {
  final String usuario;
  final String? reason;

  LogoutEvent(this.usuario, {this.reason});
}
