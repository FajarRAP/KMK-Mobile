// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class FirstTimeThroughModelAdapter extends TypeAdapter<FirstTimeThroughModel> {
  @override
  final typeId = 6;

  @override
  FirstTimeThroughModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FirstTimeThroughModel(
      organizationId: fields[0] as String,
      firstTimeThrough: fields[1] as QualityReportEntity,
      bottom: fields[2] as QualityReportEntity,
    );
  }

  @override
  void write(BinaryWriter writer, FirstTimeThroughModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.organizationId)
      ..writeByte(1)
      ..write(obj.firstTimeThrough)
      ..writeByte(2)
      ..write(obj.bottom);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FirstTimeThroughModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QualityReportModelAdapter extends TypeAdapter<QualityReportModel> {
  @override
  final typeId = 7;

  @override
  QualityReportModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QualityReportModel(
      rate: fields[0] as String,
      result: fields[1] as num,
      plan: fields[2] as num,
      details: (fields[3] as List).cast<QualityReportDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, QualityReportModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.rate)
      ..writeByte(1)
      ..write(obj.result)
      ..writeByte(2)
      ..write(obj.plan)
      ..writeByte(3)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QualityReportModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QualityReportDetailModelAdapter
    extends TypeAdapter<QualityReportDetailModel> {
  @override
  final typeId = 8;

  @override
  QualityReportDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QualityReportDetailModel(
      name: fields[0] as String,
      rate: fields[1] as String,
      result: fields[2] as num,
      plan: fields[3] as num,
    );
  }

  @override
  void write(BinaryWriter writer, QualityReportDetailModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.rate)
      ..writeByte(2)
      ..write(obj.result)
      ..writeByte(3)
      ..write(obj.plan);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QualityReportDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
