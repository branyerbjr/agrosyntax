import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../models/game_state.dart';

class UIOverlay extends Component {
  final GameState gameState;
  
  UIOverlay({required this.gameState});
  
  @override
  void render(Canvas canvas) {
    // Fondo semi-transparente para la UI
    final backgroundRect = Rect.fromLTWH(10, 10, 300, 200);
    final backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.7)
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(backgroundRect, backgroundPaint);
    
    // Borde de la UI
    final borderPaint = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    canvas.drawRect(backgroundRect, borderPaint);
    
    // Texto de información
    _drawText(canvas, '💰 Dinero: ${gameState.moneyDisplay}', 20, 35);
    _drawText(canvas, '🌱 Semillas: ${gameState.seeds}', 20, 55);
    _drawText(canvas, '💧 Agua: ${gameState.waterLevelDisplay}', 20, 75);
    _drawText(canvas, '🌡️ Temp: ${gameState.temperatureDisplay}', 20, 95);
    _drawText(canvas, '💨 Humedad: ${gameState.humidityDisplay}', 20, 115);
    _drawText(canvas, '🐟 Calidad Agua: ${gameState.waterQualityDisplay}', 20, 135);
    _drawText(canvas, '🌿 Nutrientes: ${gameState.nutrientLevelDisplay}', 20, 155);
    _drawText(canvas, '📅 Día: ${gameState.day}', 20, 175);
    
    // Instrucciones
    _drawText(canvas, 'Toca para plantar • R para regar • F para alimentar peces', 10, 220, size: 12);
  }
  
  void _drawText(Canvas canvas, String text, double x, double y, {double size = 14}) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.white,
          fontSize: size,
          fontFamily: 'monospace',
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    
    textPainter.layout();
    textPainter.paint(canvas, Offset(x, y));
  }
  
  void updateDisplay() {
    // Este método se llama para actualizar la UI
    // En Flame, el render se llama automáticamente
  }
}
