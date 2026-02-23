import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/vehicle_provider.dart';
import 'screens/inventory_screen.dart';

void main() {
  runApp(const VehicleVaultApp());
}

class VehicleVaultApp extends StatelessWidget {
  const VehicleVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VehicleProvider(),
      child: MaterialApp(
        title: 'VehicleVault',
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(),
        home: const InventoryScreen(),
      ),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1A3A5C), // deep navy
        brightness: Brightness.light,
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
