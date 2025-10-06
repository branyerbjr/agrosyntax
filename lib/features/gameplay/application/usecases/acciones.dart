import '../../domain/services/i_motor_simulacion.dart';
import '../../domain/entities/estado_cultivo.dart';

class TickSimulacion {
  final IMotorSimulacion motor;
  const TickSimulacion(this.motor);
  EstadoCultivo call(double dt, {double temperatura = 22}) {
    motor.tick(dt, temperatura: temperatura);
    return motor.estado;
  }
}

class RegarCultivo {
  final IMotorSimulacion motor;
  const RegarCultivo(this.motor);
  void call(double cantidad) => motor.regar(cantidad);
}

class AlimentarPeces {
  final IMotorSimulacion motor;
  const AlimentarPeces(this.motor);
  void call(double cantidad) => motor.alimentarPeces(cantidad);
}


