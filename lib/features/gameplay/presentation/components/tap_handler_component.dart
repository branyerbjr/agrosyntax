import 'package:flame/components.dart';
import 'package:flame/events.dart';
import '../game/flame_agro_game.dart';

class TapHandlerComponent extends Component with TapCallbacks {
  final FlameAgroGame game;
  
  TapHandlerComponent({required this.game});
  
  @override
  bool onTapDown(TapDownEvent event) {
    final tapPosition = event.localPosition;
    
    // Verificar si se tocó una planta
    for (final plant in game.plants) {
      if (plant.containsPoint(tapPosition)) {
        game.harvestPlant(plant);
        return true;
      }
    }
    
    // Si no se tocó una planta, plantar una nueva
    game.plantSeed(tapPosition);
    return true;
  }
}
