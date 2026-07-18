import 'package:flutter/material.dart';
import 'screens/tuner_screen.dart';

void main() {
  runApp(const KyaTunerApp());
}

class KyaTunerApp extends StatelessWidget {
  const KyaTunerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KYA Sound Tuner',
      theme: ThemeData.dark(),
      home: const TunerHomeScreen(),
    );
  }
}
