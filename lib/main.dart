import 'package:camille_teste_1/app/demand_status/screens/demand_status_dashboard_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demandas e status',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B132B)),
        useMaterial3: true,
      ),
      home: const DemandStatusDashboardScreen(),
    );
  }
}
