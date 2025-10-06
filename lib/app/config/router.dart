import 'package:flutter/material.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/map/presentation/pages/map_page.dart';
import '../../features/gameplay/presentation/pages/game_page.dart';
import '../../features/gameplay/presentation/pages/flame_game_page.dart';
import '../../features/map/presentation/pages/terrain_3d_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String map = '/map';
  static const String game = '/game';
  static const String flameGame = '/flame-game';
  static const String terrain3d = '/terrain3d';
}

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.home:
      return MaterialPageRoute<void>(builder: (_) => const HomePage());
    case AppRoutes.map:
      return MaterialPageRoute<void>(builder: (_) => const MapPage());
    case AppRoutes.game:
      return MaterialPageRoute<void>(builder: (_) => const GamePage());
    case AppRoutes.flameGame:
      return MaterialPageRoute<void>(builder: (_) => const FlameGamePage());
    case AppRoutes.terrain3d:
      return MaterialPageRoute<void>(builder: (_) => const Terrain3DPage());
  }
  return MaterialPageRoute<void>(
    builder: (_) => const Scaffold(
      body: Center(child: Text('Ruta no encontrada')),
    ),
  );
}


