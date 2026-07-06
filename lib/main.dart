import 'package:flutter/material.dart';
import 'screens/order_dashboard.dart';

void main() => runApp(const CampusCafeApp());

class CampusCafeApp extends StatelessWidget {
  const CampusCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GCTU Campus Cafe',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF002060),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF002060),
          foregroundColor: Colors.white,
        ),
      ),
      home: const OrderDashboard(),
    );
  }
}