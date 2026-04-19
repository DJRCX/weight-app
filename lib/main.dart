import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/dashboard_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: DigitalAgronomistApp(),
    ),
  );
}

class DigitalAgronomistApp extends StatelessWidget {
  const DigitalAgronomistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Agronomist',
      theme: AppTheme.lightTheme,
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
