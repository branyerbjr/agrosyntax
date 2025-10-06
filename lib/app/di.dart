import 'package:flutter/foundation.dart';
import 'config/env/env.dart';
import 'package:agrosyntax/features/map/domain/repositories/map_repository.dart';
import 'package:agrosyntax/features/map/infrastructure/repositories/map_repository_impl.dart';
import 'package:agrosyntax/features/gameplay/domain/services/i_motor_simulacion.dart';
import 'package:agrosyntax/features/gameplay/infrastructure/services/motor_simulacion_impl.dart';

abstract class ServiceLocator {
  static final Map<Type, Object> _instances = <Type, Object>{};

  static T get<T extends Object>() {
    final Object? instance = _instances[T];
    if (instance == null) {
      throw FlutterError('No instance registered for type $T');
    }
    return instance as T;
  }

  static void register<T extends Object>(T instance) {
    _instances[T] = instance;
  }

  static void reset() => _instances.clear();
}

Future<void> configureDependencies(AppEnvironment env) async {
  ServiceLocator.reset();

  // Logger simple por entorno
  final Logger logger = Logger(enabled: kDebugMode || env.name != 'prod');
  ServiceLocator.register<Logger>(logger);

  // Stubs de integraciones (Firebase, APIs) se inyectarán aquí según env
  // Por ahora, registrar stubs vacíos para compilar
  ServiceLocator.register<Analytics>(NoopAnalytics());

  // Features: map
  ServiceLocator.register<MapRepository>(_selectMapRepository(env));

  // Features: gameplay
  ServiceLocator.register<IMotorSimulacion>(_selectMotor(env));
}

class Logger {
  final bool enabled;
  const Logger({required this.enabled});

  void d(String message) {
    if (enabled) {
      // ignore: avoid_print
      print('[D] $message');
    }
  }

  void e(String message, [Object? error, StackTrace? stack]) {
    // ignore: avoid_print
    print('[E] $message');
    if (error != null) {
      // ignore: avoid_print
      print('  error: $error');
    }
    if (stack != null) {
      // ignore: avoid_print
      print(stack);
    }
  }
}

MapRepository _selectMapRepository(AppEnvironment env) {
  // En dev podemos usar mock/impl; aquí usamos la impl stub
  return MapRepositoryImpl();
}

IMotorSimulacion _selectMotor(AppEnvironment env) {
  return MotorSimulacionImpl();
}
// endregion

abstract class Analytics {
  void log(String event, {Map<String, Object?> params = const {}});
}

class NoopAnalytics implements Analytics {
  @override
  void log(String event, {Map<String, Object?> params = const {}}) {}
}


