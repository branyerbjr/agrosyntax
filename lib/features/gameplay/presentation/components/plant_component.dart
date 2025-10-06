import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../models/game_state.dart';

enum PlantType {
  tomato,
  lettuce,
  basil,
  pepper,
}

class PlantComponent extends RectangleComponent {
  final PlantType plantType;
  final GameState? gameState;
  
  double growth = 0.0; // 0.0 a 1.0
  double health = 100.0; // 0.0 a 100.0
  double waterLevel = 50.0; // 0.0 a 100.0
  double nutrients = 50.0; // 0.0 a 100.0
  bool isWatered = false;
  
  PlantComponent({
    required Vector2 position,
    required this.plantType,
    this.gameState,
  }) : super(
    position: position,
    size: Vector2(20, 20),
  );
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    _updateAppearance();
  }
  
  void _updateAppearance() {
    // Cambiar color según el crecimiento y salud
    Color plantColor;
    
    if (growth < 0.3) {
      // Planta joven
      plantColor = const Color(0xFF90EE90);
    } else if (growth < 0.7) {
      // Planta en crecimiento
      plantColor = const Color(0xFF32CD32);
    } else {
      // Planta madura
      plantColor = const Color(0xFF228B22);
    }
    
    // Ajustar color según la salud
    if (health < 50) {
      plantColor = Color.lerp(plantColor, Colors.brown, 0.5)!;
    }
    
    paint = Paint()..color = plantColor;
    
    // Ajustar tamaño según el crecimiento
    size = Vector2(20 + (growth * 15), 20 + (growth * 15));
  }
  
  void updateGrowth(GameState gameState) {
    // Factores que afectan el crecimiento
    double growthRate = 0.01; // Crecimiento base
    
    // Efecto del agua
    if (waterLevel > 30) {
      growthRate *= 1.2;
    } else if (waterLevel < 20) {
      growthRate *= 0.5;
    }
    
    // Efecto de nutrientes
    if (nutrients > 40) {
      growthRate *= 1.3;
    } else if (nutrients < 20) {
      growthRate *= 0.7;
    }
    
    // Efecto del clima
    if (gameState.temperature >= 20 && gameState.temperature <= 30) {
      growthRate *= 1.1;
    } else if (gameState.temperature < 15 || gameState.temperature > 35) {
      growthRate *= 0.8;
    }
    
    if (gameState.humidity >= 40 && gameState.humidity <= 80) {
      growthRate *= 1.1;
    }
    
    // Aplicar crecimiento
    growth = (growth + growthRate).clamp(0.0, 1.0);
    
    // Reducir agua con el tiempo
    waterLevel = (waterLevel - 2).clamp(0.0, 100.0);
    
    // Reducir nutrientes con el tiempo
    nutrients = (nutrients - 1).clamp(0.0, 100.0);
    
    // Actualizar salud
    _updateHealth();
    
    // Actualizar apariencia
    _updateAppearance();
  }
  
  void _updateHealth() {
    double healthChange = 0;
    
    // Efecto del agua en la salud
    if (waterLevel < 20) {
      healthChange -= 5;
    } else if (waterLevel > 70) {
      healthChange += 1;
    }
    
    // Efecto de nutrientes en la salud
    if (nutrients < 20) {
      healthChange -= 3;
    } else if (nutrients > 60) {
      healthChange += 2;
    }
    
    // Efecto del clima en la salud
    if (gameState != null) {
      if (gameState!.temperature < 10 || gameState!.temperature > 40) {
        healthChange -= 3;
      }
      
      if (gameState!.humidity < 20 || gameState!.humidity > 90) {
        healthChange -= 2;
      }
    }
    
    health = (health + healthChange).clamp(0.0, 100.0);
  }
  
  void water() {
    waterLevel = (waterLevel + 30).clamp(0.0, 100.0);
    isWatered = true;
  }
  
  void addNutrients(double amount) {
    nutrients = (nutrients + amount).clamp(0.0, 100.0);
  }
  
  void applyClimateEffects(GameState gameState) {
    // Efectos específicos del clima en esta planta
    if (gameState.temperature > 35) {
      waterLevel = (waterLevel - 5).clamp(0.0, 100.0);
    }
    
    if (gameState.humidity < 30) {
      waterLevel = (waterLevel - 3).clamp(0.0, 100.0);
    }
  }
  
  bool isReadyToHarvest() {
    return growth >= 0.8 && health >= 60;
  }
  
  double getHarvestValue() {
    if (!isReadyToHarvest()) return 0;
    
    double baseValue = switch (plantType) {
      PlantType.tomato => 15.0,
      PlantType.lettuce => 10.0,
      PlantType.basil => 8.0,
      PlantType.pepper => 20.0,
    };
    
    // Multiplicador por calidad
    double qualityMultiplier = (health / 100) * (growth);
    return baseValue * qualityMultiplier;
  }
  
  int getFoodValue() {
    if (!isReadyToHarvest()) return 0;
    
    return switch (plantType) {
      PlantType.tomato => 2,
      PlantType.lettuce => 1,
      PlantType.basil => 1,
      PlantType.pepper => 3,
    };
  }
  
  // Método para mover la planta (llamado desde el juego)
  void moveTo(Vector2 newPosition) {
    position = newPosition;
  }
}
