import 'package:flutter/material.dart';
import 'package:todo_test/core/di/di.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  runApp(const App());
}
