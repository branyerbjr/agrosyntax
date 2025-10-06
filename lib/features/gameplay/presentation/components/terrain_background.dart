import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class TerrainBackground extends RectangleComponent {
  TerrainBackground() : super(
    paint: Paint()..color = const Color(0xFF8B4513), // Color tierra
  );
  
  @override
  Future<void> onLoad() async {
    super.onLoad();
    
    // Crear patrón de terreno agrícola
    _createTerrainPattern();
  }
  
  void _createTerrainPattern() {
    // Crear líneas de cultivo
    for (int i = 0; i < 5; i++) {
      final row = RectangleComponent(
        size: Vector2(size.x, 4),
        position: Vector2(0, size.y * 0.2 + (i * size.y * 0.15)),
        paint: Paint()..color = const Color(0xFF654321),
      );
      add(row);
    }
    
    // Agregar algunos detalles de terreno
    _addTerrainDetails();
  }
  
  void _addTerrainDetails() {
    // Agregar piedras pequeñas
    for (int i = 0; i < 8; i++) {
      final stone = CircleComponent(
        radius: 3 + (i % 3),
        position: Vector2(
          (i * 50.0) % size.x,
          (i * 30.0) % size.y,
        ),
        paint: Paint()..color = const Color(0xFF696969),
      );
      add(stone);
    }
    
    // Agregar hierba
    for (int i = 0; i < 15; i++) {
      final grass = RectangleComponent(
        size: Vector2(2, 8 + (i % 5)),
        position: Vector2(
          (i * 40.0) % size.x,
          size.y - 20 - (i % 10),
        ),
        paint: Paint()..color = const Color(0xFF228B22),
      );
      add(grass);
    }
  }
}
