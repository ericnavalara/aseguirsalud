// lib/screens/home_page.dart
import 'package:flutter/material.dart';
import 'alimentos_screen.dart';
import 'diet_plan_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const AlimentosScreen(),
    const DietPlanScreen(),
  ];

  final List<String> _titles = ['Alimentos', 'Dieta'];
  final List<IconData> _icons = [Icons.fastfood, Icons.restaurant];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: List.generate(
          _pages.length,
          (i) => BottomNavigationBarItem(
            icon: Icon(_icons[i]),
            label: _titles[i],
          ),
        ),
      ),
    );
  }
}