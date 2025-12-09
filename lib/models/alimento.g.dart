// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alimento.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AlimentoAdapter extends TypeAdapter<Alimento> {
  @override
  final int typeId = 32;

  @override
  Alimento read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Alimento(
      nombre: fields[0] as String,
      calorias: fields[1] as int,
      proteinas: fields[2] as double,
      carbohidratos: fields[3] as double,
      grasas: fields[4] as double,
      porcion: fields[5] as String,
      fechaRegistro: fields[6] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Alimento obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.nombre)
      ..writeByte(1)
      ..write(obj.calorias)
      ..writeByte(2)
      ..write(obj.proteinas)
      ..writeByte(3)
      ..write(obj.carbohidratos)
      ..writeByte(4)
      ..write(obj.grasas)
      ..writeByte(5)
      ..write(obj.porcion)
      ..writeByte(6)
      ..write(obj.fechaRegistro);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlimentoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
