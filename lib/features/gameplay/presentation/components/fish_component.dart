import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../models/game_state.dart';

class FishComponent extends RectangleComponent {
  final GameState? gameState;
  
  double health = 100.0;
  double hunger = 50.0;
  double age = 0.0;
  Vector2 velocity = Vector2.zero();
  Vector2 targetPosition = Vector2.zero();
  
  FishComponent({
    required Vector2 position,
    this.gameState,
  }) : super(
    position: position,
    size: Vector2(12, 8),
  );
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    _setRandomTarget();
    _updateAppearance();
  }
  
  void _setRandomTarget() {
    final random = math.Random();
    targetPosition = Vector2(
      position.x + (random.nextDouble() - 0.5) * 60,
      position.y + (random.nextDouble() - 0.5) * 40,
    );
  }
  
  void _updateAppearance() {
    // Color del pez basado en su salud
    Color fishColor;
    if (health > 70) {
      fishColor = const Color(0xFF4169E1); // Azul saludable
    } else if (health > 40) {
      fishColor = const Color(0xFF6495ED); // Azul medio
    } else {
      fishColor = const Color(0xFFB0C4DE); // Azul pálido (enfermo)
    }
    
    paint = Paint()..color = fishColor;
  }
  
  void updateFish(GameState gameState) {
    // Actualizar edad
    age += 0.1;
    
    // Actualizar hambre
    hunger = (hunger - 1).clamp(0.0, 100.0);
    
    // Mover hacia el objetivo
    _moveTowardsTarget();
    
    // Actualizar salud basada en condiciones
    _updateHealth(gameState);
    
    // Cambiar objetivo ocasionalmente
    if (math.Random().nextDouble() < 0.02) {
      _setRandomTarget();
    }
    
    _updateAppearance();
  }
  
  void _moveTowardsTarget() {
    final direction = targetPosition - position;
    final distance = direction.length;
    
    if (distance > 5) {
      // Movimiento más suave y natural
      velocity = direction.normalized() * (15 + math.Random().nextDouble() * 10);
      position += velocity * 0.016; // Asumiendo 60 FPS
      
      // Agregar movimiento de natación (ondulación)
      position.y += math.sin(age * 0.1) * 2;
    } else {
      _setRandomTarget();
    }
    
    // Mantener el pez dentro del tanque (simplificado)
    position = Vector2(
      position.x.clamp(0, 100),
      position.y.clamp(0, 60),
    );
  }
  
  void _updateHealth(GameState gameState) {
    double healthChange = 0;
    
    // Efecto del hambre
    if (hunger < 20) {
      healthChange -= 3;
    } else if (hunger > 80) {
      healthChange += 1;
    }
    
    // Efecto de la calidad del agua
    if (gameState.waterQuality < 50) {
      healthChange -= 2;
    } else if (gameState.waterQuality > 80) {
      healthChange += 1;
    }
    
    // Efecto de la temperatura del agua
    if (gameState.temperature < 18 || gameState.temperature > 28) {
      healthChange -= 1;
    }
    
    health = (health + healthChange).clamp(0.0, 100.0);
  }
  
  void feed() {
    hunger = (hunger + 30).clamp(0.0, 100.0);
    health = (health + 5).clamp(0.0, 100.0);
  }
  
  double getWasteProduction() {
    // Los peces producen más desechos cuando están sanos y bien alimentados
    double wasteRate = 0.5; // Base
    
    if (health > 70) {
      wasteRate *= 1.5;
    }
    
    if (hunger > 60) {
      wasteRate *= 1.3;
    }
    
    return wasteRate;
  }
  
  bool isHealthy() {
    return health > 60 && hunger > 30;
  }
  
  double getValue() {
    // Valor del pez para venta
    double baseValue = 25.0;
    double healthMultiplier = health / 100;
    double ageMultiplier = math.min(age / 10, 1.0); // Más valioso cuando es adulto
    
    return baseValue * healthMultiplier * ageMultiplier;
  }
}
