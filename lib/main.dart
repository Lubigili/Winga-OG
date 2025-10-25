import 'package:flutter/material.dart';
import 'package:winga/route/route_constants.dart';
import 'package:winga/route/router.dart' as router;
import 'package:winga/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

// Winga - Tanzanian E-commerce Platform
// The most trusted, transparent, and reliable platform to buy and sell online in Tanzania.

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Winga - Tanzanian E-commerce Platform',
      theme: AppTheme.lightTheme(context),
      // Dark theme will be implemented in future updates
      themeMode: ThemeMode.light,
      onGenerateRoute: router.generateRoute,
      initialRoute: onbordingScreenRoute,
    );
  }
}
