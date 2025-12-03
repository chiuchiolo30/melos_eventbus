import 'dart:async';
import 'package:domain/interfaces/domain_event.interface.dart';

class EventBus {
  final StreamController<DomainEvent> _controller =
      StreamController<DomainEvent>.broadcast();

  void publish(DomainEvent event) => _controller.add(event);

  Stream<T> on<T extends DomainEvent>() {
    return _controller.stream.where((e) => e is T).cast<T>();
  }

  void dispose() => _controller.close();
}

final globalEventBus = EventBus();
