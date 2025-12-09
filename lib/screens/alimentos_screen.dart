import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/alimento.dart';

class AlimentosScreen extends StatefulWidget {
  const AlimentosScreen({super.key});

  @override
  State<AlimentosScreen> createState() => _AlimentosScreenState();
}

class _AlimentosScreenState extends State<AlimentosScreen> {
  late Box<Alimento> alimentosBox;
  late ValueListenable<Box<Alimento>> alimentosListenable;

  @override
  void initState() {
    super.initState();
    alimentosBox = Hive.box<Alimento>('alimentos');
    alimentosListenable = alimentosBox.listenable();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aseguirsalud - Alimentos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () async {
              final confirm = await _showConfirmDialog(context);
              if (confirm) {
                await alimentosBox.clear();
              }
            },
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: alimentosListenable,
        builder: (context, Box<Alimento> box, child) {
          if (box.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.fastfood_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No hay alimentos registrados',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Presiona el botón + para comenzar',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final alimento = box.getAt(index)!;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  title: Text(
                    alimento.nombre,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${alimento.calorias} kcal • ${alimento.porcion}'),
                      const SizedBox(height: 4),
                      Text(
                        'P: ${alimento.proteinas}g | C: ${alimento.carbohidratos}g | G: ${alimento.grasas}g',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      if (alimento.esAltoEnProteinas)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Alto en proteínas',
                            style: TextStyle(color: Colors.blue, fontSize: 11),
                          ),
                        ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => alimento.delete(),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarFormulario(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _mostrarFormulario(BuildContext context) async {
    final nombreController = TextEditingController();
    final caloriasController = TextEditingController(text: '0');
    final proteinasController = TextEditingController(text: '0.0');
    final carbohidratosController = TextEditingController(text: '0.0');
    final grasasController = TextEditingController(text: '0.0');
    final porcionController = TextEditingController(text: '100g');

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Registrar alimento'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: 'Nombre *'),
                autofocus: true,
              ),
              TextField(
                controller: caloriasController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Calorías (kcal)'),
              ),
              TextField(
                controller: proteinasController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Proteínas (g)'),
              ),
              TextField(
                controller: carbohidratosController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Carbohidratos (g)'),
              ),
              TextField(
                controller: grasasController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Grasas (g)'),
              ),
              TextField(
                controller: porcionController,
                decoration: const InputDecoration(labelText: 'Porción (ej: 100g)'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final nombre = nombreController.text.trim();
              if (nombre.isEmpty) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    const SnackBar(content: Text('El nombre es obligatorio')),
                  );
                }
                return;
              }

              final alimento = Alimento(
                nombre: nombre,
                calorias: int.tryParse(caloriasController.text) ?? 0,
                proteinas: double.tryParse(proteinasController.text) ?? 0.0,
                carbohidratos: double.tryParse(carbohidratosController.text) ?? 0.0,
                grasas: double.tryParse(grasasController.text) ?? 0.0,
                porcion: porcionController.text,
              );

              alimentosBox.add(alimento);
              Navigator.pop(ctx);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${alimento.nombre} agregado')),
                );
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  Future<bool> _showConfirmDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('¿Vaciar todos los alimentos?'),
            content: const Text('Esta acción no se puede deshacer.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancelar'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Sí, borrar todo'),
              ),
            ],
          ),
        ) ?? false;
  }
}