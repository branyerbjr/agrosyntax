import 'dart:math' as math;
import 'plant_varieties.dart';

enum MarketItemType {
  seeds,
  fertilizer,
  tools,
  fish,
  equipment,
}

class MarketItem {
  final String id;
  final String name;
  final String description;
  final String emoji;
  final double basePrice;
  final double currentPrice;
  final MarketItemType type;
  final int quantity;
  final Map<String, dynamic> properties;
  
  MarketItem({
    required this.id,
    required this.name,
    required this.description,
    required this.emoji,
    required this.basePrice,
    required this.currentPrice,
    required this.type,
    this.quantity = 1,
    this.properties = const {},
  });
  
  MarketItem copyWith({
    double? currentPrice,
    int? quantity,
  }) {
    return MarketItem(
      id: id,
      name: name,
      description: description,
      emoji: emoji,
      basePrice: basePrice,
      currentPrice: currentPrice ?? this.currentPrice,
      type: type,
      quantity: quantity ?? this.quantity,
      properties: properties,
    );
  }
}

class MarketSystem {
  final Map<String, MarketItem> _items = {};
  final Map<String, double> _priceHistory = {};
  DateTime _lastUpdate = DateTime.now();
  
  MarketSystem() {
    _initializeMarket();
  }
  
  void _initializeMarket() {
    // Semillas
    _addSeedItems();
    _addFertilizerItems();
    _addToolItems();
    _addFishItems();
    _addEquipmentItems();
  }
  
  void _addSeedItems() {
    for (final variety in PlantVariety.values) {
      final data = PlantVarietyData.getData(variety);
      if (data != null) {
        _items['seed_${variety.name}'] = MarketItem(
          id: 'seed_${variety.name}',
          name: 'Semillas de ${data.name}',
          description: data.description,
          emoji: data.emoji,
          basePrice: data.baseValue * 0.1,
          currentPrice: data.baseValue * 0.1,
          type: MarketItemType.seeds,
          properties: {
            'plantVariety': variety,
            'growthTime': data.growthTime,
            'waterRequirement': data.waterRequirement,
            'nutrientRequirement': data.nutrientRequirement,
          },
        );
      }
    }
  }
  
  void _addFertilizerItems() {
    _items['organic_fertilizer'] = MarketItem(
      id: 'organic_fertilizer',
      name: 'Fertilizante Orgánico',
      description: 'Fertilizante natural que mejora la calidad del suelo',
      emoji: '🌿',
      basePrice: 25.0,
      currentPrice: 25.0,
      type: MarketItemType.fertilizer,
      properties: {
        'nutrientBoost': 30.0,
        'soilHealth': 20.0,
        'organic': true,
      },
    );
    
    _items['chemical_fertilizer'] = MarketItem(
      id: 'chemical_fertilizer',
      name: 'Fertilizante Químico',
      description: 'Fertilizante sintético de acción rápida',
      emoji: '🧪',
      basePrice: 15.0,
      currentPrice: 15.0,
      type: MarketItemType.fertilizer,
      properties: {
        'nutrientBoost': 50.0,
        'soilHealth': -10.0,
        'organic': false,
      },
    );
    
    _items['compost'] = MarketItem(
      id: 'compost',
      name: 'Composta',
      description: 'Abono natural hecho de desechos orgánicos',
      emoji: '♻️',
      basePrice: 10.0,
      currentPrice: 10.0,
      type: MarketItemType.fertilizer,
      properties: {
        'nutrientBoost': 20.0,
        'soilHealth': 30.0,
        'organic': true,
      },
    );
  }
  
  void _addToolItems() {
    _items['watering_can'] = MarketItem(
      id: 'watering_can',
      name: 'Regadera',
      description: 'Herramienta básica para regar plantas',
      emoji: '🚿',
      basePrice: 50.0,
      currentPrice: 50.0,
      type: MarketItemType.tools,
      properties: {
        'wateringEfficiency': 1.2,
        'durability': 100.0,
      },
    );
    
    _items['pruning_shears'] = MarketItem(
      id: 'pruning_shears',
      name: 'Tijeras de Podar',
      description: 'Herramienta para podar y cosechar',
      emoji: '✂️',
      basePrice: 75.0,
      currentPrice: 75.0,
      type: MarketItemType.tools,
      properties: {
        'harvestEfficiency': 1.3,
        'durability': 100.0,
      },
    );
    
    _items['soil_tester'] = MarketItem(
      id: 'soil_tester',
      name: 'Medidor de Suelo',
      description: 'Instrumento para medir pH y nutrientes del suelo',
      emoji: '📊',
      basePrice: 100.0,
      currentPrice: 100.0,
      type: MarketItemType.tools,
      properties: {
        'soilAnalysis': true,
        'precision': 0.1,
      },
    );
  }
  
  void _addFishItems() {
    _items['goldfish'] = MarketItem(
      id: 'goldfish',
      name: 'Pez Dorado',
      description: 'Pez resistente ideal para principiantes',
      emoji: '🐠',
      basePrice: 20.0,
      currentPrice: 20.0,
      type: MarketItemType.fish,
      properties: {
        'health': 80.0,
        'wasteProduction': 1.0,
        'hardiness': 0.8,
      },
    );
    
    _items['tilapia'] = MarketItem(
      id: 'tilapia',
      name: 'Tilapia',
      description: 'Pez comestible que produce muchos desechos',
      emoji: '🐟',
      basePrice: 35.0,
      currentPrice: 35.0,
      type: MarketItemType.fish,
      properties: {
        'health': 70.0,
        'wasteProduction': 2.0,
        'hardiness': 0.6,
        'edible': true,
      },
    );
    
    _items['koi'] = MarketItem(
      id: 'koi',
      name: 'Koi',
      description: 'Pez ornamental de alto valor',
      emoji: '🐠',
      basePrice: 100.0,
      currentPrice: 100.0,
      type: MarketItemType.fish,
      properties: {
        'health': 60.0,
        'wasteProduction': 0.8,
        'hardiness': 0.4,
        'ornamental': true,
      },
    );
  }
  
  void _addEquipmentItems() {
    _items['solar_panel'] = MarketItem(
      id: 'solar_panel',
      name: 'Panel Solar',
      description: 'Genera energía limpia para el sistema',
      emoji: '☀️',
      basePrice: 500.0,
      currentPrice: 500.0,
      type: MarketItemType.equipment,
      properties: {
        'energyGeneration': 10.0,
        'efficiency': 0.8,
      },
    );
    
    _items['irrigation_system'] = MarketItem(
      id: 'irrigation_system',
      name: 'Sistema de Riego',
      description: 'Riego automático que ahorra agua',
      emoji: '💧',
      basePrice: 300.0,
      currentPrice: 300.0,
      type: MarketItemType.equipment,
      properties: {
        'waterEfficiency': 0.3,
        'automation': true,
      },
    );
    
    _items['greenhouse'] = MarketItem(
      id: 'greenhouse',
      name: 'Invernadero',
      description: 'Protege las plantas del clima extremo',
      emoji: '🏠',
      basePrice: 1000.0,
      currentPrice: 1000.0,
      type: MarketItemType.equipment,
      properties: {
        'weatherProtection': 0.5,
        'temperatureControl': 5.0,
      },
    );
  }
  
  void updatePrices() {
    final now = DateTime.now();
    final hoursSinceUpdate = now.difference(_lastUpdate).inHours;
    
    if (hoursSinceUpdate >= 1) {
      for (final item in _items.values) {
        final priceChange = (math.Random().nextDouble() - 0.5) * 0.2; // ±10%
        final newPrice = item.basePrice * (1 + priceChange);
        _items[item.id] = item.copyWith(currentPrice: newPrice);
        _priceHistory[item.id] = newPrice;
      }
      _lastUpdate = now;
    }
  }
  
  List<MarketItem> getItemsByType(MarketItemType type) {
    return _items.values.where((item) => item.type == type).toList();
  }
  
  List<MarketItem> getAllItems() {
    return _items.values.toList();
  }
  
  MarketItem? getItem(String id) {
    return _items[id];
  }
  
  bool buyItem(String id, int quantity) {
    final item = _items[id];
    if (item != null) {
      // Aquí se implementaría la lógica de compra
      return true;
    }
    return false;
  }
  
  double getItemPrice(String id) {
    return _items[id]?.currentPrice ?? 0.0;
  }
  
  double getPriceChange(String id) {
    final item = _items[id];
    if (item != null) {
      return ((item.currentPrice - item.basePrice) / item.basePrice) * 100;
    }
    return 0.0;
  }
  
  List<MarketItem> getBestDeals() {
    final items = _items.values.toList();
    items.sort((a, b) => getPriceChange(a.id).compareTo(getPriceChange(b.id)));
    return items.take(5).toList();
  }
  
  List<MarketItem> getMostExpensive() {
    final items = _items.values.toList();
    items.sort((a, b) => b.currentPrice.compareTo(a.currentPrice));
    return items.take(5).toList();
  }
}
