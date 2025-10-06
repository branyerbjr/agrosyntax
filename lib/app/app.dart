import 'package:flutter/material.dart';
import 'config/router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agro Game Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      onGenerateRoute: onGenerateRoute,
      initialRoute: AppRoutes.home,
    );
  }
}

// Home placeholder eliminado; navegación inicia en MapPage


