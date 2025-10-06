import 'package:flutter/material.dart';

enum Season {
  spring,
  summer,
  autumn,
  winter,
}

class SeasonSystem {
  Season currentSeason = Season.spring;
  int dayOfYear = 1;
  int year = 1;
  
  // Duración de cada estación en días
  static const int seasonLength = 30;
  
  void advanceDay() {
    dayOfYear++;
    
    // Cambiar de estación cada 30 días
    if (dayOfYear > seasonLength * 4) {
      dayOfYear = 1;
      year++;
    }
    
    // Determinar estación actual
    if (dayOfYear <= seasonLength) {
      currentSeason = Season.spring;
    } else if (dayOfYear <= seasonLength * 2) {
      currentSeason = Season.summer;
    } else if (dayOfYear <= seasonLength * 3) {
      currentSeason = Season.autumn;
    } else {
      currentSeason = Season.winter;
    }
  }
  
  String getSeasonName() {
    return switch (currentSeason) {
      Season.spring => 'Primavera',
      Season.summer => 'Verano',
      Season.autumn => 'Otoño',
      Season.winter => 'Invierno',
    };
  }
  
  String getSeasonEmoji() {
    return switch (currentSeason) {
      Season.spring => '🌸',
      Season.summer => '☀️',
      Season.autumn => '🍂',
      Season.winter => '❄️',
    };
  }
  
  double getSeasonTemperatureModifier() {
    return switch (currentSeason) {
      Season.spring => 0.0, // Temperatura base
      Season.summer => 8.0, // Más cálido
      Season.autumn => -2.0, // Ligeramente más frío
      Season.winter => -10.0, // Mucho más frío
    };
  }
  
  double getSeasonHumidityModifier() {
    return switch (currentSeason) {
      Season.spring => 10.0, // Más húmedo
      Season.summer => -5.0, // Más seco
      Season.autumn => 5.0, // Húmedo
      Season.winter => 0.0, // Normal
    };
  }
  
  double getSeasonGrowthMultiplier() {
    return switch (currentSeason) {
      Season.spring => 1.3, // Mejor crecimiento
      Season.summer => 1.1, // Buen crecimiento
      Season.autumn => 0.8, // Crecimiento reducido
      Season.winter => 0.4, // Crecimiento muy lento
    };
  }
  
  List<String> getAvailablePlants() {
    return switch (currentSeason) {
      Season.spring => [
        'Tomate', 'Lechuga', 'Zanahoria', 'Rábano', 'Espinaca',
        'Albahaca', 'Perejil', 'Cebolla', 'Ajo', 'Guisantes'
      ],
      Season.summer => [
        'Tomate', 'Pimiento', 'Berenjena', 'Calabacín', 'Pepino',
        'Maíz', 'Girasol', 'Albahaca', 'Orégano', 'Romero'
      ],
      Season.autumn => [
        'Col', 'Brócoli', 'Coliflor', 'Espinaca', 'Lechuga',
        'Rábano', 'Zanahoria', 'Remolacha', 'Acelga', 'Cebolla'
      ],
      Season.winter => [
        'Espinaca', 'Acelga', 'Rábano', 'Lechuga', 'Col',
        'Brócoli', 'Coliflor', 'Ajo', 'Cebolla', 'Perejil'
      ],
    };
  }
  
  String getSeasonDescription() {
    return switch (currentSeason) {
      Season.spring => 'Temporada de siembra y crecimiento. Las plantas crecen más rápido.',
      Season.summer => 'Temporada de cosecha. Muchas plantas están listas para recoger.',
      Season.autumn => 'Temporada de preparación. Algunas plantas crecen más lento.',
      Season.winter => 'Temporada de descanso. Solo plantas resistentes al frío crecen.',
    };
  }
  
  Color getSeasonColor() {
    return switch (currentSeason) {
      Season.spring => Colors.green,
      Season.summer => Colors.orange,
      Season.autumn => Colors.brown,
      Season.winter => Colors.blue,
    };
  }
  
  int getDaysUntilNextSeason() {
    int currentSeasonDay = ((dayOfYear - 1) % seasonLength) + 1;
    return seasonLength - currentSeasonDay + 1;
  }
  
  String getSeasonProgress() {
    int currentSeasonDay = ((dayOfYear - 1) % seasonLength) + 1;
    double progress = currentSeasonDay / seasonLength;
    return '${(progress * 100).toInt()}%';
  }
}
