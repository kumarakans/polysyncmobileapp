import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'screens/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Polysync',
      theme: buildAppTheme(),
      home: const SplashScreen(),
    );
  }
}
