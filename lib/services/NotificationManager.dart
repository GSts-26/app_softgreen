import 'package:flutter/material.dart';

/// Gestor de notificaciones para manejar la actualización en tiempo real
class NotificationManager {
  static final NotificationManager _instance = NotificationManager._internal();

  factory NotificationManager() {
    return _instance;
  }

  NotificationManager._internal();

  // Stream de notificaciones nuevas
  final List<VoidCallback> _listeners = [];

  /// Registrar un listener para actualizaciones de notificaciones
  void addListener(VoidCallback listener) {
    _listeners.add(listener);
  }

  /// Remover un listener
  void removeListener(VoidCallback listener) {
    _listeners.remove(listener);
  }

  /// Notificar a todos los listeners que hay una notificación nueva
  void notifyNewNotification() {
    for (var listener in _listeners) {
      listener();
    }
  }

  /// Limpiar todos los listeners
  void dispose() {
    _listeners.clear();
  }
}
