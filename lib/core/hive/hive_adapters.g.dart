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

class ThresholdModelAdapter extends TypeAdapter<ThresholdModel> {
  @override
  final typeId = 9;

  @override
  ThresholdModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ThresholdModel(
      orgId: fields[0] as String,
      periodMonth: fields[1] as String,
      category: fields[2] as String,
      thresholdName: fields[3] as String,
      thresholdType: fields[4] as String,
      min: (fields[5] as num).toInt(),
      mid: (fields[6] as num).toInt(),
      max: (fields[7] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, ThresholdModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.orgId)
      ..writeByte(1)
      ..write(obj.periodMonth)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.thresholdName)
      ..writeByte(4)
      ..write(obj.thresholdType)
      ..writeByte(5)
      ..write(obj.min)
      ..writeByte(6)
      ..write(obj.mid)
      ..writeByte(7)
      ..write(obj.max);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThresholdModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FirstTimeThroughCategoryModelAdapter
    extends TypeAdapter<FirstTimeThroughCategoryModel> {
  @override
  final typeId = 10;

  @override
  FirstTimeThroughCategoryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FirstTimeThroughCategoryModel(
      report: fields[0] as QualityReportDetailEntity,
      details: (fields[1] as List).cast<QualityReportDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, FirstTimeThroughCategoryModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.report)
      ..writeByte(1)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FirstTimeThroughCategoryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
