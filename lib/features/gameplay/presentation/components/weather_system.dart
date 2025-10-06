import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../models/weather_state.dart';

class WeatherSystem extends Component {
  WeatherState weatherState = WeatherState();
  final List<RainDrop> rainDrops = [];
  final List<SnowFlake> snowFlakes = [];
  final List<Cloud> clouds = [];
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    _generateClouds();
  }
  
  @override
  void update(double dt) {
    super.update(dt);
    _updateWeather(dt);
    _updateParticles(dt);
  }
  
  void _updateWeather(double dt) {
    // Cambiar clima ocasionalmente
    if (math.Random().nextDouble() < 0.001) {
      _changeWeather();
    }
    
    // Actualizar efectos del clima
    switch (weatherState.currentWeather) {
      case WeatherType.rainy:
        _addRainDrops();
        break;
      case WeatherType.snowy:
        _addSnowFlakes();
        break;
      case WeatherType.stormy:
        _addRainDrops();
        _addLightning();
        break;
      case WeatherType.sunny:
        _clearParticles();
        break;
      case WeatherType.cloudy:
        _moveClouds();
        break;
    }
  }
  
  void _changeWeather() {
    final random = math.Random();
    final weatherTypes = WeatherType.values;
    weatherState.currentWeather = weatherTypes[random.nextInt(weatherTypes.length)];
    
    // Actualizar temperatura según el clima
    switch (weatherState.currentWeather) {
      case WeatherType.sunny:
        weatherState.temperature = 25 + random.nextDouble() * 10;
        weatherState.humidity = 40 + random.nextDouble() * 20;
        break;
      case WeatherType.rainy:
        weatherState.temperature = 15 + random.nextDouble() * 10;
        weatherState.humidity = 70 + random.nextDouble() * 25;
        break;
      case WeatherType.snowy:
        weatherState.temperature = -5 + random.nextDouble() * 10;
        weatherState.humidity = 60 + random.nextDouble() * 20;
        break;
      case WeatherType.stormy:
        weatherState.temperature = 18 + random.nextDouble() * 8;
        weatherState.humidity = 80 + random.nextDouble() * 15;
        break;
      case WeatherType.cloudy:
        weatherState.temperature = 20 + random.nextDouble() * 8;
        weatherState.humidity = 50 + random.nextDouble() * 25;
        break;
    }
  }
  
  void _generateClouds() {
    for (int i = 0; i < 5; i++) {
      clouds.add(Cloud(
        position: Vector2(
          math.Random().nextDouble() * 800,
          math.Random().nextDouble() * 100,
        ),
        size: Vector2(60 + math.Random().nextDouble() * 40, 30),
      ));
    }
  }
  
  void _addRainDrops() {
    if (rainDrops.length < 50) {
      rainDrops.add(RainDrop(
        position: Vector2(
          math.Random().nextDouble() * 800,
          -10,
        ),
        velocity: Vector2(0, 200 + math.Random().nextDouble() * 100),
      ));
    }
  }
  
  void _addSnowFlakes() {
    if (snowFlakes.length < 30) {
      snowFlakes.add(SnowFlake(
        position: Vector2(
          math.Random().nextDouble() * 800,
          -10,
        ),
        velocity: Vector2(
          (math.Random().nextDouble() - 0.5) * 50,
          50 + math.Random().nextDouble() * 50,
        ),
      ));
    }
  }
  
  void _addLightning() {
    // Efecto de relámpago (parpadeo de pantalla)
    if (math.Random().nextDouble() < 0.01) {
      // Aquí podrías agregar un efecto de flash
    }
  }
  
  void _moveClouds() {
    for (final cloud in clouds) {
      cloud.position.x += 10;
      if (cloud.position.x > 850) {
        cloud.position.x = -50;
      }
    }
  }
  
  void _clearParticles() {
    rainDrops.clear();
    snowFlakes.clear();
  }
  
  void _updateParticles(double dt) {
    // Actualizar gotas de lluvia
    rainDrops.removeWhere((drop) {
      drop.position += drop.velocity * dt;
      return drop.position.y > 600;
    });
    
    // Actualizar copos de nieve
    snowFlakes.removeWhere((flake) {
      flake.position += flake.velocity * dt;
      flake.rotation += dt * 2;
      return flake.position.y > 600;
    });
  }
  
  @override
  void render(Canvas canvas) {
    // Renderizar nubes
    for (final cloud in clouds) {
      _renderCloud(canvas, cloud);
    }
    
    // Renderizar gotas de lluvia
    for (final drop in rainDrops) {
      _renderRainDrop(canvas, drop);
    }
    
    // Renderizar copos de nieve
    for (final flake in snowFlakes) {
      _renderSnowFlake(canvas, flake);
    }
  }
  
  void _renderCloud(Canvas canvas, Cloud cloud) {
    final paint = Paint()..color = Colors.white.withOpacity(0.8);
    canvas.drawOval(
      Rect.fromLTWH(cloud.position.x, cloud.position.y, cloud.size.x, cloud.size.y),
      paint,
    );
  }
  
  void _renderRainDrop(Canvas canvas, RainDrop drop) {
    final paint = Paint()..color = Colors.blue.withOpacity(0.7);
    canvas.drawLine(
      Offset(drop.position.x, drop.position.y),
      Offset(drop.position.x, drop.position.y + 5),
      paint,
    );
  }
  
  void _renderSnowFlake(Canvas canvas, SnowFlake flake) {
    canvas.save();
    canvas.translate(flake.position.x, flake.position.y);
    canvas.rotate(flake.rotation);
    
    final paint = Paint()..color = Colors.white.withOpacity(0.9);
    canvas.drawCircle(Offset.zero, 2, paint);
    
    canvas.restore();
  }
  
  String getWeatherDescription() {
    return switch (weatherState.currentWeather) {
      WeatherType.sunny => '☀️ Soleado',
      WeatherType.rainy => '🌧️ Lluvioso',
      WeatherType.snowy => '❄️ Nevando',
      WeatherType.stormy => '⛈️ Tormenta',
      WeatherType.cloudy => '☁️ Nublado',
    };
  }
  
  Color getWeatherColor() {
    return switch (weatherState.currentWeather) {
      WeatherType.sunny => Colors.yellow,
      WeatherType.rainy => Colors.blue,
      WeatherType.snowy => Colors.lightBlue,
      WeatherType.stormy => Colors.purple,
      WeatherType.cloudy => Colors.grey,
    };
  }
}

class RainDrop {
  Vector2 position;
  Vector2 velocity;
  
  RainDrop({required this.position, required this.velocity});
}

class SnowFlake {
  Vector2 position;
  Vector2 velocity;
  double rotation = 0;
  
  SnowFlake({required this.position, required this.velocity});
}

class Cloud {
  Vector2 position;
  Vector2 size;
  
  Cloud({required this.position, required this.size});
}
