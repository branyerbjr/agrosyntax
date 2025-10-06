import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class GridSystem extends Component {
  final int gridWidth;
  final int gridHeight;
  final double cellSize;
  final bool showGrid;
  
  GridSystem({
    required this.gridWidth,
    required this.gridHeight,
    required this.cellSize,
    this.showGrid = true,
  });
  
  @override
  void render(Canvas canvas) {
    if (!showGrid) return;
    
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    // Dibujar líneas verticales
    for (int x = 0; x <= gridWidth; x++) {
      final startX = x * cellSize;
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX, gridHeight * cellSize),
        paint,
      );
    }
    
    // Dibujar líneas horizontales
    for (int y = 0; y <= gridHeight; y++) {
      final startY = y * cellSize;
      canvas.drawLine(
        Offset(0, startY),
        Offset(gridWidth * cellSize, startY),
        paint,
      );
    }
  }
  
  Vector2 getGridPosition(int gridX, int gridY) {
    return Vector2(gridX * cellSize, gridY * cellSize);
  }
  
  Vector2 getNearestGridPosition(Vector2 worldPosition) {
    final gridX = (worldPosition.x / cellSize).round();
    final gridY = (worldPosition.y / cellSize).round();
    return getGridPosition(gridX, gridY);
  }
  
  bool isValidGridPosition(int gridX, int gridY) {
    return gridX >= 0 && gridX < gridWidth && gridY >= 0 && gridY < gridHeight;
  }
  
  List<Vector2> getAvailablePositions() {
    final positions = <Vector2>[];
    for (int x = 0; x < gridWidth; x++) {
      for (int y = 0; y < gridHeight; y++) {
        positions.add(getGridPosition(x, y));
      }
    }
    return positions;
  }
}
