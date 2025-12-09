// lib/screens/metas_screen.dart
import 'package:flutter/material.dart';
import '../models/meta_diaria.dart';

class MetasScreen extends StatefulWidget {
  const MetasScreen({super.key});

  @override
  State<MetasScreen> createState() => _MetasScreenState();
}

class _MetasScreenState extends State<MetasScreen> {
  late Future<MetaDiaria> _futureMeta;
  late TextEditingController _desayunoCtrl;
  late TextEditingController _comidaCtrl;
  late TextEditingController _cenaCtrl;
  late TextEditingController _colacionesCtrl;

  @override
  void initState() {
    super.initState();
    _futureMeta = MetaDiaria.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🎯 Metas Diarias')),
      body: FutureBuilder<MetaDiaria>(
        future: _futureMeta,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final meta = snapshot.data!;
          _initControllers(meta);
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Configura tus metas calóricas por comida:', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 20),
                _buildCampo('🌅 Desayuno (kcal)', _desayunoCtrl),
                _buildCampo('🥗 Comida (kcal)', _comidaCtrl),
                _buildCampo('🌙 Cena (kcal)', _cenaCtrl),
                _buildCampo('🍎 Colaciones (kcal)', _colacionesCtrl),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: _guardar,
                  icon: const Icon(Icons.save),
                  label: const Text('Guardar metas'),
                ),
                const SizedBox(height: 20),
                Text(
                  'Total: ${meta.total.toStringAsFixed(0)} kcal',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _initControllers(MetaDiaria meta) {
    _desayunoCtrl = TextEditingController(text: meta.desayunoKcal.toString());
    _comidaCtrl = TextEditingController(text: meta.comidaKcal.toString());
    _cenaCtrl = TextEditingController(text: meta.cenaKcal.toString());
    _colacionesCtrl = TextEditingController(text: meta.colacionesKcal.toString());
  }

  Widget _buildCampo(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(labelText: label),
        keyboardType: TextInputType.number,
      ),
    );
  }

  Future<void> _guardar() async {
    final meta = MetaDiaria(
      desayunoKcal: double.tryParse(_desayunoCtrl.text) ?? 500,
      comidaKcal: double.tryParse(_comidaCtrl.text) ?? 700,
      cenaKcal: double.tryParse(_cenaCtrl.text) ?? 600,
      colacionesKcal: double.tryParse(_colacionesCtrl.text) ?? 200,
    );
    await meta.save();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Metas guardadas')),
      );
    }
  }
}