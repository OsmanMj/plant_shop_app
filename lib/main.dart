import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/discover_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const PlantShopApp(),
    ),
  );
}

class PlantShopApp extends StatelessWidget {
  const PlantShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green.shade800,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2C3E2D)),
          headlineSmall: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2C3E2D)),
          titleLarge: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2C3E2D)),
          bodyLarge: TextStyle(color: Color(0xFF4A5D4E)),
          bodyMedium: TextStyle(color: Color(0xFF6B7E6F)),
        ),
      ),
      home: const DiscoverScreen(),
    );
  }
}
