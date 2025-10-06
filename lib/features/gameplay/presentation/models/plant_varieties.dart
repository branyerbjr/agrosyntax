import 'season_system.dart';
import 'package:flutter/material.dart';

enum PlantVariety {
  // Verduras de hoja
  lettuce,
  spinach,
  kale,
  arugula,
  
  // Verduras de raíz
  carrot,
  radish,
  beet,
  turnip,
  
  // Frutas
  tomato,
  pepper,
  cucumber,
  eggplant,
  
  // Hierbas
  basil,
  parsley,
  cilantro,
  mint,
  
  // Legumbres
  beans,
  peas,
  lentils,
  
  // Granos
  corn,
  wheat,
  quinoa,
}

class PlantVarietyData {
  final String name;
  final String emoji;
  final double baseValue;
  final int baseFoodValue;
  final double growthTime; // Días para madurar
  final double waterRequirement; // 0-100
  final double nutrientRequirement; // 0-100
  final double temperatureTolerance; // Rango de temperatura óptima
  final List<Season> preferredSeasons;
  final String description;
  final List<String> benefits;
  
  const PlantVarietyData({
    required this.name,
    required this.emoji,
    required this.baseValue,
    required this.baseFoodValue,
    required this.growthTime,
    required this.waterRequirement,
    required this.nutrientRequirement,
    required this.temperatureTolerance,
    required this.preferredSeasons,
    required this.description,
    required this.benefits,
  });
  
  static const Map<PlantVariety, PlantVarietyData> data = {
    // Verduras de hoja
    PlantVariety.lettuce: PlantVarietyData(
      name: 'Lechuga',
      emoji: '🥬',
      baseValue: 8.0,
      baseFoodValue: 1,
      growthTime: 45.0,
      waterRequirement: 70.0,
      nutrientRequirement: 40.0,
      temperatureTolerance: 15.0,
      preferredSeasons: [Season.spring, Season.autumn],
      description: 'Verdura de hoja verde, rica en vitaminas A y K',
      benefits: ['Bajo en calorías', 'Alto en fibra', 'Fácil de cultivar'],
    ),
    
    PlantVariety.spinach: PlantVarietyData(
      name: 'Espinaca',
      emoji: '🥬',
      baseValue: 12.0,
      baseFoodValue: 2,
      growthTime: 40.0,
      waterRequirement: 60.0,
      nutrientRequirement: 50.0,
      temperatureTolerance: 10.0,
      preferredSeasons: [Season.spring, Season.autumn, Season.winter],
      description: 'Superalimento rico en hierro y antioxidantes',
      benefits: ['Alto en hierro', 'Rico en antioxidantes', 'Resistente al frío'],
    ),
    
    PlantVariety.kale: PlantVarietyData(
      name: 'Col Rizada',
      emoji: '🥬',
      baseValue: 15.0,
      baseFoodValue: 2,
      growthTime: 60.0,
      waterRequirement: 50.0,
      nutrientRequirement: 60.0,
      temperatureTolerance: 5.0,
      preferredSeasons: [Season.autumn, Season.winter],
      description: 'Una de las verduras más nutritivas del mundo',
      benefits: ['Súper nutritivo', 'Muy resistente', 'Alto valor nutricional'],
    ),
    
    // Verduras de raíz
    PlantVariety.carrot: PlantVarietyData(
      name: 'Zanahoria',
      emoji: '🥕',
      baseValue: 10.0,
      baseFoodValue: 2,
      growthTime: 75.0,
      waterRequirement: 50.0,
      nutrientRequirement: 30.0,
      temperatureTolerance: 20.0,
      preferredSeasons: [Season.spring, Season.autumn],
      description: 'Raíz dulce rica en betacaroteno y vitamina A',
      benefits: ['Mejora la visión', 'Alto en vitamina A', 'Dulce natural'],
    ),
    
    PlantVariety.radish: PlantVarietyData(
      name: 'Rábano',
      emoji: '🥕',
      baseValue: 6.0,
      baseFoodValue: 1,
      growthTime: 25.0,
      waterRequirement: 60.0,
      nutrientRequirement: 20.0,
      temperatureTolerance: 15.0,
      preferredSeasons: [Season.spring, Season.autumn],
      description: 'Crecimiento rápido, sabor picante y refrescante',
      benefits: ['Crecimiento rápido', 'Sabor picante', 'Fácil de cultivar'],
    ),
    
    // Frutas
    PlantVariety.tomato: PlantVarietyData(
      name: 'Tomate',
      emoji: '🍅',
      baseValue: 15.0,
      baseFoodValue: 3,
      growthTime: 80.0,
      waterRequirement: 80.0,
      nutrientRequirement: 70.0,
      temperatureTolerance: 25.0,
      preferredSeasons: [Season.spring, Season.summer],
      description: 'Fruta versátil rica en licopeno y vitamina C',
      benefits: ['Alto en licopeno', 'Rico en vitamina C', 'Muy versátil'],
    ),
    
    PlantVariety.pepper: PlantVarietyData(
      name: 'Pimiento',
      emoji: '🫑',
      baseValue: 20.0,
      baseFoodValue: 2,
      growthTime: 90.0,
      waterRequirement: 70.0,
      nutrientRequirement: 60.0,
      temperatureTolerance: 30.0,
      preferredSeasons: [Season.summer],
      description: 'Fruta colorida rica en vitamina C y antioxidantes',
      benefits: ['Alto en vitamina C', 'Colorido', 'Sabor dulce'],
    ),
    
    // Hierbas
    PlantVariety.basil: PlantVarietyData(
      name: 'Albahaca',
      emoji: '🌿',
      baseValue: 25.0,
      baseFoodValue: 1,
      growthTime: 60.0,
      waterRequirement: 60.0,
      nutrientRequirement: 40.0,
      temperatureTolerance: 25.0,
      preferredSeasons: [Season.spring, Season.summer],
      description: 'Hierba aromática esencial en la cocina mediterránea',
      benefits: ['Muy aromática', 'Alto valor', 'Cocina gourmet'],
    ),
    
    PlantVariety.mint: PlantVarietyData(
      name: 'Menta',
      emoji: '🌿',
      baseValue: 30.0,
      baseFoodValue: 1,
      growthTime: 50.0,
      waterRequirement: 80.0,
      nutrientRequirement: 30.0,
      temperatureTolerance: 20.0,
      preferredSeasons: [Season.spring, Season.summer],
      description: 'Hierba refrescante con propiedades digestivas',
      benefits: ['Refrescante', 'Digestiva', 'Fácil propagación'],
    ),
    
    // Legumbres
    PlantVariety.beans: PlantVarietyData(
      name: 'Frijoles',
      emoji: '🫘',
      baseValue: 18.0,
      baseFoodValue: 4,
      growthTime: 70.0,
      waterRequirement: 60.0,
      nutrientRequirement: 50.0,
      temperatureTolerance: 25.0,
      preferredSeasons: [Season.spring, Season.summer],
      description: 'Legumbre rica en proteínas y fibra',
      benefits: ['Alto en proteínas', 'Rico en fibra', 'Nutritivo'],
    ),
    
    // Granos
    PlantVariety.corn: PlantVarietyData(
      name: 'Maíz',
      emoji: '🌽',
      baseValue: 12.0,
      baseFoodValue: 5,
      growthTime: 100.0,
      waterRequirement: 70.0,
      nutrientRequirement: 60.0,
      temperatureTolerance: 30.0,
      preferredSeasons: [Season.summer],
      description: 'Cereal básico rico en carbohidratos y fibra',
      benefits: ['Alto rendimiento', 'Básico alimentario', 'Versátil'],
    ),
  };
  
  static PlantVarietyData? getData(PlantVariety variety) {
    return data[variety];
  }
  
  static List<PlantVariety> getVarietiesForSeason(Season season) {
    return data.entries
        .where((entry) => entry.value.preferredSeasons.contains(season))
        .map((entry) => entry.key)
        .toList();
  }
  
  static List<PlantVariety> getEasyToGrow() {
    return data.entries
        .where((entry) => entry.value.waterRequirement <= 60 && 
                         entry.value.nutrientRequirement <= 40)
        .map((entry) => entry.key)
        .toList();
  }
  
  static List<PlantVariety> getHighValue() {
    return data.entries
        .where((entry) => entry.value.baseValue >= 20)
        .map((entry) => entry.key)
        .toList();
  }
}
