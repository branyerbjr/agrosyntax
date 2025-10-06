enum WeatherType {
  sunny,
  rainy,
  snowy,
  stormy,
  cloudy,
}

class WeatherState {
  WeatherType currentWeather = WeatherType.sunny;
  double temperature = 25.0; // °C
  double humidity = 50.0; // %
  double windSpeed = 5.0; // km/h
  double pressure = 1013.25; // hPa
  
  // Efectos del clima en la agricultura
  double getGrowthMultiplier() {
    return switch (currentWeather) {
      WeatherType.sunny => 1.2, // Crecimiento acelerado
      WeatherType.rainy => 1.1, // Bueno para el crecimiento
      WeatherType.snowy => 0.3, // Crecimiento muy lento
      WeatherType.stormy => 0.8, // Crecimiento reducido
      WeatherType.cloudy => 0.9, // Crecimiento ligeramente reducido
    };
  }
  
  double getWaterConsumptionMultiplier() {
    return switch (currentWeather) {
      WeatherType.sunny => 1.5, // Más consumo de agua
      WeatherType.rainy => 0.3, // Menos consumo (lluvia)
      WeatherType.snowy => 0.5, // Consumo reducido
      WeatherType.stormy => 0.7, // Consumo moderado
      WeatherType.cloudy => 0.8, // Consumo reducido
    };
  }
  
  double getFishHealthMultiplier() {
    return switch (currentWeather) {
      WeatherType.sunny => 1.0, // Normal
      WeatherType.rainy => 1.1, // Mejor oxigenación
      WeatherType.snowy => 0.7, // Agua más fría
      WeatherType.stormy => 0.9, // Estrés por ruido
      WeatherType.cloudy => 1.0, // Normal
    };
  }
  
  String getWeatherEffect() {
    return switch (currentWeather) {
      WeatherType.sunny => 'Las plantas crecen más rápido pero necesitan más agua',
      WeatherType.rainy => 'Las plantas reciben agua natural, crecimiento acelerado',
      WeatherType.snowy => 'Crecimiento muy lento, las plantas necesitan protección',
      WeatherType.stormy => 'Condiciones difíciles, crecimiento reducido',
      WeatherType.cloudy => 'Crecimiento normal, condiciones estables',
    };
  }
  
  bool isExtremeWeather() {
    return currentWeather == WeatherType.stormy || 
           currentWeather == WeatherType.snowy;
  }
  
  String getTemperatureDescription() {
    if (temperature < 0) return 'Muy frío';
    if (temperature < 10) return 'Frío';
    if (temperature < 20) return 'Templado';
    if (temperature < 30) return 'Cálido';
    return 'Muy cálido';
  }
  
  String getHumidityDescription() {
    if (humidity < 30) return 'Muy seco';
    if (humidity < 50) return 'Seco';
    if (humidity < 70) return 'Húmedo';
    return 'Muy húmedo';
  }
}
