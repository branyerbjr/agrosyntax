import '../entities/estado_cultivo.dart';

abstract class IMotorSimulacion {
  EstadoCultivo get estado;
  void tick(double deltaSeconds, {double temperatura = 22});
  void regar(double cantidad); // 0..1
  void alimentarPeces(double cantidad); // 0..1, aumenta nutrientes con retraso
}


