import 'package:flutter/material.dart';
import 'package:todo_test/core/router/app_router.dart';
import 'package:todo_test/core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'Todo App',
    theme: AppTheme.lightTheme,
    darkTheme: AppTheme.darkTheme,
    themeMode: ThemeMode.system,
    routerConfig: AppRouter.instance.router,
    debugShowCheckedModeBanner: false,
  );
}
