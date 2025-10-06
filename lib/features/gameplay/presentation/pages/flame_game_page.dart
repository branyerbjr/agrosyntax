import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flame/game.dart';
import '../game/flame_agro_game.dart';

class FlameGamePage extends StatefulWidget {
  const FlameGamePage({super.key});

  @override
  State<FlameGamePage> createState() => _FlameGamePageState();
}

class _FlameGamePageState extends State<FlameGamePage> {
  late FlameAgroGame game;
  
  @override
  void initState() {
    super.initState();
    game = FlameAgroGame();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌱 Agro Game - Agricultura Vertical'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.store),
            onPressed: _showMarketDialog,
          ),
          IconButton(
            icon: const Icon(Icons.emoji_events),
            onPressed: _showAchievementsDialog,
          ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: _showHelpDialog,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _showSettingsDialog,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Juego Flame
          GameWidget<FlameAgroGame>.controlled(
            gameFactory: () => game,
          ),
          
          // Panel superior - Información del clima y estación
          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: _buildTopPanel(),
          ),
          
          // Panel lateral derecho - Información rápida
          Positioned(
            top: 80,
            right: 10,
            child: _buildQuickInfo(),
          ),
          
          // Panel inferior - Controles organizados
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            child: _buildBottomPanel(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => game.advanceDay(),
        backgroundColor: Colors.orange,
        child: const Icon(Icons.skip_next, color: Colors.white),
        tooltip: 'Avanzar día',
      ),
    );
  }
  
  Widget _buildTopPanel() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Información del clima
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                game.weatherSystem.getWeatherDescription(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '🌡️ ${game.gameState.temperature.toStringAsFixed(1)}°C',
                style: const TextStyle(color: Colors.orange, fontSize: 14),
              ),
            ],
          ),
          
          // Información de la estación
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${game.seasonSystem.getSeasonEmoji()} ${game.seasonSystem.getSeasonName()}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                'Día ${game.gameState.day}',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
          
          // Información de recursos
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '💰 ${game.gameState.moneyDisplay}',
                style: const TextStyle(color: Colors.yellow, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                '🌱 ${game.gameState.seeds} semillas',
                style: const TextStyle(color: Colors.green, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildBottomPanel() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Controles de acción
          _buildControlButton(
            icon: Icons.water_drop,
            label: 'Regar',
            onPressed: () => game.waterPlants(),
            color: Colors.blue,
          ),
          _buildControlButton(
            icon: Icons.pets,
            label: 'Alimentar',
            onPressed: () => game.feedFish(),
            color: Colors.orange,
          ),
          _buildControlButton(
            icon: Icons.cleaning_services,
            label: 'Limpiar',
            onPressed: () => game.waterTank.cleanWater(),
            color: Colors.cyan,
          ),
          
          // Separador
          Container(
            width: 2,
            height: 40,
            color: Colors.white.withOpacity(0.3),
          ),
          
          // Controles de cámara
          _buildCameraButton(Icons.zoom_in, () => game.zoomIn()),
          _buildCameraButton(Icons.zoom_out, () => game.zoomOut()),
          _buildCameraButton(Icons.center_focus_strong, () => game.resetCamera()),
        ],
      ),
    );
  }
  
  
  Widget _buildCameraButton(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white, size: 20),
        padding: EdgeInsets.zero,
      ),
    );
  }
  
  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        minimumSize: const Size(80, 32),
      ),
    );
  }
  
  Widget _buildQuickInfo() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '📊 Estadísticas',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          
          // Fila 1: Plantas y Peces
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStatItem('🌱', '${game.plants.length}', 'plantas'),
              const SizedBox(width: 16),
              _buildStatItem('🐟', '${game.fishes.length}', 'peces'),
            ],
          ),
          const SizedBox(height: 8),
          
          // Fila 2: Cosechas y Calidad
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStatItem('📈', '${game.gameState.totalHarvests}', 'cosechas'),
              const SizedBox(width: 16),
              _buildStatItem('💧', '${game.gameState.waterQuality.toStringAsFixed(0)}%', 'agua'),
            ],
          ),
          const SizedBox(height: 8),
          
          // Fila 3: Nutrientes y Progreso
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildStatItem('🌿', '${game.gameState.nutrientLevel.toStringAsFixed(0)}%', 'nutrientes'),
              const SizedBox(width: 16),
              _buildStatItem('🏆', '${game.achievementSystem.getCompletionPercentage().toStringAsFixed(0)}%', 'logros'),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatItem(String emoji, String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 20),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
  
  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎮 Cómo Jugar'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🌱 AGRICULTURA VERTICAL CON ACUAPONIA', 
                   style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Text('• Toca en el terreno para plantar semillas'),
              Text('• Arrastra las plantas para moverlas'),
              Text('• Usa "Regar" para dar agua a las plantas'),
              Text('• Los peces producen nutrientes para las plantas'),
              Text('• Toca las plantas maduras para cosechar'),
              Text('• Mantén la calidad del agua alta'),
              Text('• El clima afecta el crecimiento'),
              Text('• Usa las flechas para mover la cámara'),
              Text('• Usa +/- para hacer zoom'),
              Text('• Arrastra con el mouse para mover la vista'),
              SizedBox(height: 12),
              Text('🎯 OBJETIVO: Maximizar la producción sostenible'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }
  
  
  void _showMarketDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🏪 Mercado'),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: Column(
            children: [
              const Text('💰 Dinero: \${game.gameState.money.toStringAsFixed(0)}'),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    _buildMarketItem('Semillas de Tomate', '🍅', 5.0, 'Semillas para cultivar tomates'),
                    _buildMarketItem('Fertilizante Orgánico', '🌿', 25.0, 'Mejora la calidad del suelo'),
                    _buildMarketItem('Pez Dorado', '🐠', 20.0, 'Pez resistente para acuaponia'),
                    _buildMarketItem('Panel Solar', '☀️', 500.0, 'Genera energía limpia'),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildMarketItem(String name, String emoji, double price, String description) {
    return Card(
      child: ListTile(
        leading: Text(emoji, style: const TextStyle(fontSize: 24)),
        title: Text(name),
        subtitle: Text(description),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('\$${price.toStringAsFixed(0)}'),
            ElevatedButton(
              onPressed: () {
                // Implementar compra
              },
              child: const Text('Comprar'),
            ),
          ],
        ),
      ),
    );
  }
  
  void _showAchievementsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🏆 Logros'),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: Column(
            children: [
              Text('Progreso: ${game.achievementSystem.getCompletionPercentage().toStringAsFixed(0)}%'),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: game.achievementSystem.getAllAchievements().map((achievement) {
                    return Card(
                      color: achievement.isUnlocked ? Colors.green.shade100 : Colors.grey.shade100,
                      child: ListTile(
                        leading: Text(achievement.emoji, style: const TextStyle(fontSize: 24)),
                        title: Text(achievement.title),
                        subtitle: Text(achievement.description),
                        trailing: achievement.isUnlocked 
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : Text('+\$${achievement.reward}'),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
  
  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('⚙️ Configuración'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.speed),
              title: const Text('Velocidad del juego'),
              subtitle: Slider(
                value: 1.0, // Placeholder
                min: 0.5,
                max: 3.0,
                divisions: 5,
                onChanged: (value) {
                  // Implementar cambio de velocidad
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.volume_up),
              title: const Text('Sonidos'),
              trailing: Switch(
                value: true, // Placeholder
                onChanged: (value) {
                  // Implementar toggle de sonidos
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
