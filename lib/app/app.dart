import 'package:flutter/material.dart';
import 'package:shopsphere/screens/dashboard_screen.dart';
import 'package:shopsphere/app/Routes/app_routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShopSphere',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const DashboardScreen(),
      routes: AppRoutes.routes,
    );
  }
}