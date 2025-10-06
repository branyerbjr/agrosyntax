class GameState {
  // Recursos del jugador
  double money = 100.0;
  int seeds = 10;
  double waterLevel = 100.0;
  int food = 0;
  
  // Condiciones climáticas
  double temperature = 25.0; // °C
  double humidity = 60.0; // %
  
  // Estado del sistema acuapónico
  double waterQuality = 100.0; // %
  double nutrientLevel = 50.0; // %
  
  // Estadísticas del juego
  int day = 1;
  int totalHarvests = 0;
  double totalEarnings = 0.0;
  
  // Métodos para actualizar el estado
  void advanceDay() {
    day++;
    // Regenerar agua lentamente
    waterLevel = (waterLevel + 5).clamp(0.0, 100.0);
    
    // Degradar calidad del agua con el tiempo
    waterQuality = (waterQuality - 2).clamp(0.0, 100.0);
    
    // Regenerar nutrientes lentamente
    nutrientLevel = (nutrientLevel + 1).clamp(0.0, 100.0);
  }
  
  void addMoney(double amount) {
    money += amount;
    totalEarnings += amount;
  }
  
  void spendMoney(double amount) {
    if (money >= amount) {
      money -= amount;
    }
  }
  
  void addHarvest() {
    totalHarvests++;
  }
  
  // Getters para la UI
  String get moneyDisplay => '\$${money.toStringAsFixed(0)}';
  String get waterLevelDisplay => '${waterLevel.toStringAsFixed(0)}%';
  String get temperatureDisplay => '${temperature.toStringAsFixed(1)}°C';
  String get humidityDisplay => '${humidity.toStringAsFixed(0)}%';
  String get waterQualityDisplay => '${waterQuality.toStringAsFixed(0)}%';
  String get nutrientLevelDisplay => '${nutrientLevel.toStringAsFixed(0)}%';
}
