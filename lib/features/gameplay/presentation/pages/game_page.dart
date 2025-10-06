import 'dart:async';

import 'package:flutter/material.dart';

import 'package:agrosyntax/features/gameplay/application/usecases/acciones.dart';
import 'package:agrosyntax/features/gameplay/domain/services/i_motor_simulacion.dart';
import 'package:agrosyntax/features/gameplay/domain/entities/estado_cultivo.dart';
import 'package:agrosyntax/app/di.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late final IMotorSimulacion motor;
  late final TickSimulacion tick;
  late final RegarCultivo regar;
  late final AlimentarPeces alimentar;

  EstadoCultivo _estado = const EstadoCultivo(humedad: 0.5, nutrientes: 0.5, salud: 0.6);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    motor = ServiceLocator.get<IMotorSimulacion>();
    tick = TickSimulacion(motor);
    regar = RegarCultivo(motor);
    alimentar = AlimentarPeces(motor);
    _estado = motor.estado;
    _timer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      setState(() {
        _estado = tick(0.5);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gameplay (MVP)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Estados'),
            const SizedBox(height: 8),
            _Indicator(label: 'Humedad', value: _estado.humedad),
            _Indicator(label: 'Nutrientes', value: _estado.nutrientes),
            _Indicator(label: 'Salud', value: _estado.salud),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => regar(1.0)),
                    icon: const Icon(Icons.opacity),
                    label: const Text('Regar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => alimentar(1.0)),
                    icon: const Icon(Icons.set_meal),
                    label: const Text('Alimentar peces'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Indicator extends StatelessWidget {
  final String label;
  final double value;
  const _Indicator({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label)),
          Expanded(
            child: LinearProgressIndicator(value: value.clamp(0.0, 1.0)),
          ),
          const SizedBox(width: 8),
          Text((value * 100).toStringAsFixed(0) + '%'),
        ],
      ),
    );
  }
}


