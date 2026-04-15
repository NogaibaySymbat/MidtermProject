import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/app_state.dart';
import 'screens/splash_screen.dart';
import 'theme.dart';

void main() {
  runApp(const CoffeeLoverApp());
}

class CoffeeLoverApp extends StatelessWidget {
  const CoffeeLoverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'Coffee Lover',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const SplashScreen(),
      ),
    );
  }
}