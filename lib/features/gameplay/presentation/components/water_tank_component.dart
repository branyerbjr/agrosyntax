import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../models/game_state.dart';

class WaterTankComponent extends RectangleComponent {
  final GameState? gameState;
  
  double waterLevel = 100.0;
  double waterQuality = 100.0;
  
  WaterTankComponent({
    required Vector2 position,
    required Vector2 size,
    this.gameState,
  }) : super(
    position: position,
    size: size,
  );
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    _updateAppearance();
  }
  
  void _updateAppearance() {
    // Color del agua basado en la calidad
    Color waterColor;
    if (waterQuality > 80) {
      waterColor = const Color(0xFF87CEEB); // Azul claro (agua limpia)
    } else if (waterQuality > 50) {
      waterColor = const Color(0xFF4682B4); // Azul medio
    } else if (waterQuality > 25) {
      waterColor = const Color(0xFF8B4513); // Marrón (agua sucia)
    } else {
      waterColor = const Color(0xFF2F4F4F); // Gris oscuro (agua muy sucia)
    }
    
    paint = Paint()..color = waterColor;
    
    // Agregar borde del tanque
    final border = RectangleComponent(
      size: size,
      position: Vector2.zero(),
      paint: Paint()
        ..color = const Color(0xFF696969)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    add(border);
  }
  
  void updateTank(GameState gameState) {
    // Degradar calidad del agua con el tiempo
    waterQuality = (waterQuality - 0.5).clamp(0.0, 100.0);
    
    // Efecto de los peces en la calidad del agua
    // (Más peces = más desechos = peor calidad)
    double fishEffect = gameState.nutrientLevel / 100;
    waterQuality = (waterQuality - fishEffect).clamp(0.0, 100.0);
    
    // Actualizar nivel de agua
    waterLevel = (waterLevel - 0.2).clamp(0.0, 100.0);
    
    // Sincronizar con el estado del juego
    gameState.waterQuality = waterQuality;
    
    _updateAppearance();
  }
  
  void addWater(double amount) {
    waterLevel = (waterLevel + amount).clamp(0.0, 100.0);
  }
  
  void improveQuality(double amount) {
    waterQuality = (waterQuality + amount).clamp(0.0, 100.0);
  }
  
  void cleanWater() {
    // Limpiar el agua (costoso pero efectivo)
    waterQuality = 100.0;
  }
  
  bool needsCleaning() {
    return waterQuality < 30;
  }
  
  bool hasEnoughWater() {
    return waterLevel > 20;
  }
  
  double getWaterForPlants() {
    if (waterLevel > 10) {
      waterLevel -= 10;
      return 10;
    }
    return 0;
  }
}
