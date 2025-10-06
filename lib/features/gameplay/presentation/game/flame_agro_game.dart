import 'dart:async';
import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../components/terrain_background.dart';
import '../components/plant_component.dart';
import '../components/fish_component.dart';
import '../components/water_tank_component.dart';
import '../components/ui_overlay.dart';
import '../components/tap_handler_component.dart';
import '../components/weather_system.dart';
import '../components/grid_system.dart';
import '../models/game_state.dart';
import '../models/weather_state.dart';
import '../models/season_system.dart';
import '../models/achievement_system.dart';
import '../models/market_system.dart';
import '../models/plant_varieties.dart';

class FlameAgroGame extends FlameGame with HasCollisionDetection {
  GameState gameState = GameState();
  late TerrainBackground terrainBackground;
  late UIOverlay uiOverlay;
  late GridSystem gridSystem;
  WeatherSystem weatherSystem = WeatherSystem();
  
  final List<PlantComponent> plants = [];
  final List<FishComponent> fishes = [];
  late WaterTankComponent waterTank;
  
  // Nuevos sistemas
  SeasonSystem seasonSystem = SeasonSystem();
  AchievementSystem achievementSystem = AchievementSystem();
  MarketSystem marketSystem = MarketSystem();
  
  Timer? gameTimer;
  Timer? climateTimer;
  Timer? marketTimer;
  
  @override
  Future<void> onLoad() async {
    // El estado del juego ya está inicializado
    
    // Configurar tamaño del mundo del juego
    world = World();
    camera.viewfinder.visibleGameSize = size;
    
    // Configurar controles de cámara
    camera.viewfinder.angle = 0;
    camera.viewfinder.zoom = 1.0;
    
    // Cargar componentes del juego
    await _loadGameComponents();
    
    // Iniciar timers de simulación
    _startGameTimers();
    
    // Agregar sistema de clima
    add(weatherSystem);
    
    // Agregar overlay de UI
    uiOverlay = UIOverlay(gameState: gameState);
    add(uiOverlay);
    
    // Agregar manejador de toques
    add(TapHandlerComponent(game: this));
  }
  
  Future<void> _loadGameComponents() async {
    // Fondo del terreno
    terrainBackground = TerrainBackground();
    add(terrainBackground);
    
    // Sistema de cuadrícula
    gridSystem = GridSystem(
      gridWidth: 20,
      gridHeight: 15,
      cellSize: 40,
      showGrid: true,
    );
    add(gridSystem);
    
    // Tanque de agua para acuaponia
    waterTank = WaterTankComponent(
      position: Vector2(size.x * 0.8, size.y * 0.3),
      size: Vector2(120, 80),
    );
    add(waterTank);
    
    // Agregar algunos peces iniciales
    for (int i = 0; i < 3; i++) {
      final fish = FishComponent(
        position: Vector2(
          waterTank.position.x + 20 + (i * 30),
          waterTank.position.y + 20,
        ),
      );
      fishes.add(fish);
      add(fish);
    }
  }
  
  void _startGameTimers() {
    // Timer principal del juego (cada segundo)
    gameTimer = Timer(1.0, onTick: _updateGameState, repeat: true);
    
    // Timer de cambios climáticos (cada 10 segundos)
    climateTimer = Timer(10.0, onTick: _updateClimate, repeat: true);
    
    // Timer del mercado (cada 30 segundos)
    marketTimer = Timer(30.0, onTick: _updateMarket, repeat: true);
  }
  
  void _updateGameState() {
    // Actualizar crecimiento de plantas con efectos del clima y estación
    for (final plant in plants) {
      plant.updateGrowth(gameState);
      _applyWeatherEffects(plant);
      _applySeasonEffects(plant);
    }
    
    // Actualizar peces
    for (final fish in fishes) {
      fish.updateFish(gameState);
    }
    
    // Actualizar tanque de agua
    waterTank.updateTank(gameState);
    
    // Actualizar nutrientes de acuaponia
    _updateAquaponics();
    
    // Verificar logros
    _checkAchievements();
    
    // Actualizar UI
    uiOverlay.updateDisplay();
  }
  
  void _updateClimate() {
    // Simular cambios climáticos
    final random = math.Random();
    gameState.temperature = 15 + random.nextDouble() * 20; // 15-35°C
    gameState.humidity = 30 + random.nextDouble() * 50; // 30-80%
    
    // Efectos del clima en las plantas
    for (final plant in plants) {
      plant.applyClimateEffects(gameState);
    }
  }
  
  void _updateAquaponics() {
    // Los peces producen desechos que fertilizan las plantas
    double totalWaste = 0;
    for (final fish in fishes) {
      totalWaste += fish.getWasteProduction();
    }
    
    // Distribuir nutrientes a las plantas
    if (plants.isNotEmpty) {
      final nutrientsPerPlant = totalWaste / plants.length;
      for (final plant in plants) {
        plant.addNutrients(nutrientsPerPlant);
      }
    }
  }
  
  // Métodos de interacción del jugador
  void plantSeed(Vector2 position) {
    if (gameState.seeds > 0) {
      // Usar la cuadrícula para posicionar la planta
      final gridPosition = gridSystem.getNearestGridPosition(position);
      
      // Verificar que no haya otra planta en esa posición
      bool positionOccupied = false;
      for (final plant in plants) {
        if ((plant.position - gridPosition).length < 20) {
          positionOccupied = true;
          break;
        }
      }
      
      if (!positionOccupied) {
        final plant = PlantComponent(
          position: gridPosition,
          plantType: PlantType.tomato, // Por defecto tomate
        );
        plants.add(plant);
        add(plant);
        gameState.seeds--;
      }
    }
  }
  
  void waterPlants() {
    if (gameState.waterLevel > 0) {
      for (final plant in plants) {
        plant.water();
      }
      gameState.waterLevel -= 10;
      if (gameState.waterLevel < 0) gameState.waterLevel = 0;
    }
  }
  
  void addFish() {
    if (gameState.money >= 50) {
      final fish = FishComponent(
        position: Vector2(
          waterTank.position.x + math.Random().nextDouble() * 80,
          waterTank.position.y + math.Random().nextDouble() * 40,
        ),
      );
      fishes.add(fish);
      add(fish);
      gameState.spendMoney(50);
    }
  }
  
  void feedFish() {
    if (gameState.money >= 10) {
      for (final fish in fishes) {
        fish.feed();
      }
      gameState.spendMoney(10);
    }
  }
  
  void harvestPlant(PlantComponent plant) {
    if (plant.isReadyToHarvest()) {
      gameState.addMoney(plant.getHarvestValue());
      gameState.food += plant.getFoodValue();
      gameState.addHarvest();
      plants.remove(plant);
      plant.removeFromParent();
    }
  }
  
  void advanceDay() {
    gameState.advanceDay();
    seasonSystem.advanceDay();
  }
  
  void _updateMarket() {
    marketSystem.updatePrices();
  }
  
  void _applyWeatherEffects(PlantComponent plant) {
    final weatherMultiplier = weatherSystem.weatherState.getGrowthMultiplier();
    // Aplicar efectos del clima en el crecimiento
    plant.growth = (plant.growth * weatherMultiplier).clamp(0.0, 1.0);
  }
  
  void _applySeasonEffects(PlantComponent plant) {
    final seasonMultiplier = seasonSystem.getSeasonGrowthMultiplier();
    // Aplicar efectos de la estación en el crecimiento
    plant.growth = (plant.growth * seasonMultiplier).clamp(0.0, 1.0);
  }
  
  void _checkAchievements() {
    // Verificar logro de primera cosecha
    if (gameState.totalHarvests >= 1) {
      achievementSystem.unlockAchievement(AchievementType.firstHarvest);
    }
    
    // Verificar logro de maestro agricultor
    if (gameState.totalHarvests >= 100) {
      achievementSystem.unlockAchievement(AchievementType.masterFarmer);
    }
    
    // Verificar logro de pulgar verde
    final healthyPlants = plants.where((p) => p.health > 70).length;
    if (healthyPlants >= 10) {
      achievementSystem.unlockAchievement(AchievementType.greenThumb);
    }
    
    // Verificar logro de cuidador de peces
    final healthyFish = fishes.where((f) => f.health > 70).length;
    if (healthyFish >= 5) {
      achievementSystem.unlockAchievement(AchievementType.fishKeeper);
    }
    
    // Verificar logro de millonario
    if (gameState.money >= 10000) {
      achievementSystem.unlockAchievement(AchievementType.millionaire);
    }
  }
  
  // Nuevos métodos para el mercado
  bool buyFromMarket(String itemId, int quantity) {
    final item = marketSystem.getItem(itemId);
    if (item != null && gameState.money >= item.currentPrice * quantity) {
      gameState.spendMoney(item.currentPrice * quantity);
      return true;
    }
    return false;
  }
  
  // Nuevos métodos para plantar variedades específicas
  void plantSpecificVariety(Vector2 position, PlantVariety variety) {
    if (gameState.seeds > 0) {
      final plant = PlantComponent(
        position: position,
        plantType: _convertVarietyToType(variety),
      );
      plants.add(plant);
      add(plant);
      gameState.seeds--;
    }
  }
  
  PlantType _convertVarietyToType(PlantVariety variety) {
    // Conversión básica - puedes expandir esto
    return switch (variety) {
      PlantVariety.tomato => PlantType.tomato,
      PlantVariety.lettuce => PlantType.lettuce,
      PlantVariety.basil => PlantType.basil,
      PlantVariety.pepper => PlantType.pepper,
      _ => PlantType.tomato, // Por defecto
    };
  }
  
  // Métodos de control de cámara
  void moveCamera(Vector2 direction) {
    camera.viewfinder.position += direction;
  }
  
  void zoomIn() {
    camera.viewfinder.zoom = (camera.viewfinder.zoom * 1.2).clamp(0.5, 3.0);
  }
  
  void zoomOut() {
    camera.viewfinder.zoom = (camera.viewfinder.zoom / 1.2).clamp(0.5, 3.0);
  }
  
  void resetCamera() {
    camera.viewfinder.position = Vector2.zero();
    camera.viewfinder.zoom = 1.0;
  }
  
  void centerOnPosition(Vector2 position) {
    camera.viewfinder.position = position - size / 2;
  }
  
  // Método para mover plantas (llamado desde la UI)
  void movePlant(PlantComponent plant, Vector2 newPosition) {
    plant.moveTo(newPosition);
  }
  
  
  @override
  void onRemove() {
    gameTimer?.stop();
    climateTimer?.stop();
    marketTimer?.stop();
    super.onRemove();
  }
}
