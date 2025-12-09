// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'alimentos_screen.dart';
import 'diet_plan_screen.dart';
// Si tienes otras pantallas, impórtalas aquí

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Lista de pantallas (deben ser StatefulWidget o StatelessWidget)
  final List<Widget> _screens = [
    const AlimentosScreen(),
    const DietPlanScreen(), // ← asegúrate de que exista
    const Center(child: Text('Metas (próximamente)')),
    const Center(child: Text('Historial (próximamente)')),
  ];

  final List<String> _titles = [
    'Alimentos',
    'Dieta',
    'Metas',
    'Historial',
  ];

  final List<IconData> _icons = [
    Icons.fastfood,
    Icons.restaurant,
    Icons.flag,
    Icons.history,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: List.generate(_screens.length, (i) => BottomNavigationBarItem(
          icon: Icon(_icons[i]),
          label: _titles[i],
        )),
      ),
    );
  }
}