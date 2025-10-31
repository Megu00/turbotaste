// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FoodModelAdapter extends TypeAdapter<FoodModel> {
  @override
  final int typeId = 0;

  @override
  FoodModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FoodModel(
      productname: fields[0] as String,
      productdesc: fields[2] as String,
      productcategory: fields[3] as String,
      productprice: fields[4] as num,
      productrating: fields[5] as num,
      foodId: fields[6] as String,
      foodSize: fields[7] as String,
      foodAuantite: fields[8] as int,
      foodimage: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FoodModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.productname)
      ..writeByte(1)
      ..write(obj.foodimage)
      ..writeByte(2)
      ..write(obj.productdesc)
      ..writeByte(3)
      ..write(obj.productcategory)
      ..writeByte(4)
      ..write(obj.productprice)
      ..writeByte(5)
      ..write(obj.productrating)
      ..writeByte(6)
      ..write(obj.foodId)
      ..writeByte(7)
      ..write(obj.foodSize)
      ..writeByte(8)
      ..write(obj.foodAuantite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FoodModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
