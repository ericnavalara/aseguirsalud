// lib/models/meta_diaria.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class MetaDiaria {
  final double desayunoKcal;
  final double comidaKcal;
  final double cenaKcal;
  final double colacionesKcal;

  MetaDiaria({
    this.desayunoKcal = 500,
    this.comidaKcal = 700,
    this.cenaKcal = 600,
    this.colacionesKcal = 200,
  });

  double get total => desayunoKcal + comidaKcal + cenaKcal + colacionesKcal;

  factory MetaDiaria.fromJson(Map<String, dynamic> json) => MetaDiaria(
    desayunoKcal: (json['desayuno'] as num?)?.toDouble() ?? 500,
    comidaKcal: (json['comida'] as num?)?.toDouble() ?? 700,
    cenaKcal: (json['cena'] as num?)?.toDouble() ?? 600,
    colacionesKcal: (json['colaciones'] as num?)?.toDouble() ?? 200,
  );

  Map<String, dynamic> toJson() => {
    'desayuno': desayunoKcal,
    'comida': comidaKcal,
    'cena': cenaKcal,
    'colaciones': colacionesKcal,
  };

  // ✅ Persistencia
  static const _key = 'meta_diaria';

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(toJson()));
  }

  static Future<MetaDiaria> load() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_key);
    if (jsonStr == null) return MetaDiaria();
    return MetaDiaria.fromJson(json.decode(jsonStr));
  }
}
