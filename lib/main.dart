//import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/alimento.dart';
import 'screens/alimentos_screen.dart'; // ✅ usado → sin warning

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Inicializa Hive
  await Hive.initFlutter();

  // 2. Registra los adaptadores (si usas objetos personalizados, ej. Alimento)
  Hive.registerAdapter(
    AlimentoAdapter(),
  ); // ← descomenta si tienes modelos Hive

  // 🔁 Intenta abrir. Si falla por tipo incompatible, reinicia la caja.
  try {
    await Hive.openBox<Alimento>('alimentos');
  } catch (e) {
    // Detecta específicamente el error de typeId o tipo incorrecto
    if (e.toString().contains('unknown typeId') ||
        e.toString().contains('already open and of type Box<dynamic>')) {
      debugPrint(
        '🔄 [DEV] Reiniciando caja "alimentos" por incompatibilidad de tipo...',
      );
      await Hive.deleteBoxFromDisk('alimentos');
      await Hive.openBox<Alimento>('alimentos');
    } else {
      rethrow; // otro error real
    }
  }
  runApp(const AseguirSaludApp());
}

class AseguirSaludApp extends StatelessWidget {
  const AseguirSaludApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aseguirsalud',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const HomePage(), // ✅ HomePage con navegación
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AseguirSalud'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Selecciona una opción',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 32),
            _buildMenuButton(context, Icons.opacity, 'Glucosa', () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const GlucosaScreen()));
            }),
            _buildMenuButton(context, Icons.favorite, 'Presión arterial', () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const PresionScreen()));
            }),
            _buildMenuButton(context, Icons.medical_services, 'Medicamentos', () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicamentosScreen()));
            }),
            _buildMenuButton(
              context,
              Icons.restaurant,
              'Alimentos / Dietas',
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AlimentosScreen()),
                ); // ✅ sin 'const'
              },
            ),
            _buildMenuButton(context, Icons.science, 'Estudios médicos', () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const EstudiosScreen()));
            }),
            _buildMenuButton(context, Icons.save_alt, 'Backup / Exportar', () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const BackupScreen()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor, size: 28),
        title: Text(label, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
