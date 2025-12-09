import 'package:hive/hive.dart';

part 'alimento.g.dart';

@HiveType(typeId: 32)
class Alimento extends HiveObject {
  @HiveField(0)
  String nombre;

  @HiveField(1)
  int calorias;

  @HiveField(2)
  double proteinas;

  @HiveField(3)
  double carbohidratos;

  @HiveField(4)
  double grasas;

  @HiveField(5)
  String porcion;

  @HiveField(6)
  DateTime fechaRegistro; // ✅ ahora es non-nullable (mejor para consistencia)

  Alimento({
    required this.nombre,
    this.calorias = 0,
    this.proteinas = 0.0,
    this.carbohidratos = 0.0,
    this.grasas = 0.0,
    this.porcion = '1 porción',
    DateTime? fechaRegistro, // ← parámetro local
  }) : fechaRegistro = fechaRegistro ?? DateTime.now(); // ✅ asignación única

  Map<String, double> get macros => {
        'proteínas': proteinas,
        'carbohidratos': carbohidratos,
        'grasas': grasas,
      };

  bool get esAltoEnProteinas =>
      calorias > 0 && (proteinas * 4) / calorias > 0.2;

  @override
  String toString() {
    return '$nombre • $calorias kcal ($porcion)';
  }
}