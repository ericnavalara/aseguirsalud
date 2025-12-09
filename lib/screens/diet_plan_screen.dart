// lib/screens/diet_plan_screen.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/alimento.dart';

class DietPlanScreen extends StatelessWidget {
  const DietPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alimentosBox = Hive.box<Alimento>('alimentos');

    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: alimentosBox.listenable(),
        builder: (context, Box<Alimento> box, child) {
          final alimentos = box.values.toList();

          return alimentos.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.dining, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'No hay alimentos en tu dieta',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Agrega alimentos en la pestaña "Alimentos"',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: alimentos.length,
                  itemBuilder: (context, index) {
                    final alimento = alimentos[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        leading: const Icon(Icons.restaurant, color: Colors.green),
                        title: Text(alimento.nombre),
                        subtitle: Text(
                          '${alimento.calorias} kcal • ${alimento.porcion}',
                        ),
                        trailing: Text('${alimento.proteinas}g P',
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    );
                  },
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Acción futura: añadir a dieta (ej: desayuno/comida/cena)
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Próximamente: asignar a comida')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}