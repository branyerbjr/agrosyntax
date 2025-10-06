import '../../domain/entities/estado_cultivo.dart';
import '../../domain/services/i_motor_simulacion.dart';

class MotorSimulacionImpl implements IMotorSimulacion {
  EstadoCultivo _estado = const EstadoCultivo(humedad: 0.5, nutrientes: 0.5, salud: 0.6);
  double _colaNutrientes = 0.0; // aporte diferido por peces

  @override
  EstadoCultivo get estado => _estado;

  @override
  void tick(double deltaSeconds, {double temperatura = 22}) {
    final double evap = (0.01 + (temperatura - 20) * 0.002) * deltaSeconds;
    double humedad = (_estado.humedad - evap).clamp(0.0, 1.0);

    final double absorcion = 0.005 * deltaSeconds;
    double nutrientes = (_estado.nutrientes - absorcion + _colaNutrientes).clamp(0.0, 1.0);
    _colaNutrientes = 0.0;

    final double humedadScore = 1.0 - (humedad - 0.7).abs(); // óptimo ~0.7
    final double nutriScore = 1.0 - (nutrientes - 0.6).abs(); // óptimo ~0.6
    double salud = ((humedadScore + nutriScore) / 2).clamp(0.0, 1.0);

    _estado = EstadoCultivo(humedad: humedad, nutrientes: nutrientes, salud: salud);
  }

  @override
  void regar(double cantidad) {
    final double h = (_estado.humedad + (0.3 * cantidad)).clamp(0.0, 1.0);
    _estado = _estado.copyWith(humedad: h);
  }

  @override
  void alimentarPeces(double cantidad) {
    _colaNutrientes = (_colaNutrientes + 0.1 * cantidad).clamp(0.0, 1.0);
  }
}


