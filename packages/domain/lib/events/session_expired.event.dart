import 'package:domain/interfaces/domain_event.interface.dart';

class SessionExpiredEvent extends DomainEvent {
  final String reason;
  final DateTime expiredAt;

  SessionExpiredEvent(this.reason, {DateTime? expiredAt})
      : expiredAt = expiredAt ?? DateTime.now();
}
