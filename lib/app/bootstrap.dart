import 'dart:async';

import 'package:flutter/material.dart';

import 'app.dart';
import 'config/env/env.dart';
import 'di.dart';

Future<void> bootstrap({AppEnvironment? env}) async {
  WidgetsFlutterBinding.ensureInitialized();

  final AppEnvironment environment = env ?? const AppEnvironment.dev();
  await _configureDependencies(environment);

  runApp(const App());
}

Future<void> _configureDependencies(AppEnvironment env) async {
  await configureDependencies(env);
}


