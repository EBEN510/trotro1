import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const TroTroTrack());
}

class TroTroTrack extends StatelessWidget {
  const TroTroTrack({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TroTroTrack',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: const SplashScreen(),
    );
  }
}
