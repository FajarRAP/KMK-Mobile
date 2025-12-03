// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class ThresholdModelAdapter extends TypeAdapter<ThresholdModel> {
  @override
  final typeId = 0;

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

class SummaryModelAdapter extends TypeAdapter<SummaryModel> {
  @override
  final typeId = 1;

  @override
  SummaryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SummaryModel(
      name: fields[0] as String,
      rate: fields[1] as String,
      result: fields[2] as String,
      target: fields[3] as String,
      lastResult: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SummaryModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.rate)
      ..writeByte(2)
      ..write(obj.result)
      ..writeByte(3)
      ..write(obj.target)
      ..writeByte(4)
      ..write(obj.lastResult);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SummaryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductionByOrganizationModelAdapter
    extends TypeAdapter<ProductionByOrganizationModel> {
  @override
  final typeId = 2;

  @override
  ProductionByOrganizationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductionByOrganizationModel(
      organizationId: fields[0] as String,
      buildings: (fields[1] as List).cast<ProductionBuildingEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, ProductionByOrganizationModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.organizationId)
      ..writeByte(1)
      ..write(obj.buildings);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductionByOrganizationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductionBuildingModelAdapter
    extends TypeAdapter<ProductionBuildingModel> {
  @override
  final typeId = 3;

  @override
  ProductionBuildingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductionBuildingModel(
      building: fields[0] as String,
      rate: fields[1] as String,
      result: (fields[2] as num).toInt(),
      plan: (fields[3] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, ProductionBuildingModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.building)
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
      other is ProductionBuildingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ProductionByBuildingModelAdapter
    extends TypeAdapter<ProductionByBuildingModel> {
  @override
  final typeId = 4;

  @override
  ProductionByBuildingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductionByBuildingModel(
      line: fields[0] as String,
      rate: fields[1] as String,
      result: (fields[2] as num).toInt(),
      plan: (fields[3] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, ProductionByBuildingModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.line)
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
      other is ProductionByBuildingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SettingRatioByOrganizationModelAdapter
    extends TypeAdapter<SettingRatioByOrganizationModel> {
  @override
  final typeId = 5;

  @override
  SettingRatioByOrganizationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingRatioByOrganizationModel(
      organizationId: fields[0] as String,
      buildings: (fields[1] as List).cast<BuildingEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, SettingRatioByOrganizationModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.organizationId)
      ..writeByte(1)
      ..write(obj.buildings);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingRatioByOrganizationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SettingRatioBuildingModelAdapter
    extends TypeAdapter<SettingRatioBuildingModel> {
  @override
  final typeId = 6;

  @override
  SettingRatioBuildingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingRatioBuildingModel(
      building: fields[0] as String,
      rate: fields[1] as String,
      result: (fields[2] as num).toDouble(),
      plan: (fields[3] as num).toDouble(),
    );
  }

  @override
  void write(BinaryWriter writer, SettingRatioBuildingModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.building)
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
      other is SettingRatioBuildingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SettingRatioByBuildingModelAdapter
    extends TypeAdapter<SettingRatioByBuildingModel> {
  @override
  final typeId = 7;

  @override
  SettingRatioByBuildingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SettingRatioByBuildingModel(
      line: fields[0] as String,
      rate: fields[1] as String,
      result: (fields[2] as num).toDouble(),
      plan: (fields[3] as num).toDouble(),
    );
  }

  @override
  void write(BinaryWriter writer, SettingRatioByBuildingModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.line)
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
      other is SettingRatioByBuildingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostBudgetModelAdapter extends TypeAdapter<CostBudgetModel> {
  @override
  final typeId = 8;

  @override
  CostBudgetModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostBudgetModel(
      type: fields[0] as String,
      rate: fields[1] as String,
      result: fields[2] as String,
      plan: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CostBudgetModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.type)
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
      other is CostBudgetModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FirstTimeThroughModelAdapter extends TypeAdapter<FirstTimeThroughModel> {
  @override
  final typeId = 9;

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
  final typeId = 10;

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
  final typeId = 11;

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

class FirstTimeThroughCategoryModelAdapter
    extends TypeAdapter<FirstTimeThroughCategoryModel> {
  @override
  final typeId = 12;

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

class SustainabilityModelAdapter extends TypeAdapter<SustainabilityModel> {
  @override
  final typeId = 13;

  @override
  SustainabilityModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SustainabilityModel(
      organizationId: fields[0] as String,
      index: fields[1] as String,
      buckets: (fields[2] as List).cast<BucketEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, SustainabilityModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.organizationId)
      ..writeByte(1)
      ..write(obj.index)
      ..writeByte(2)
      ..write(obj.buckets);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SustainabilityModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BucketModelAdapter extends TypeAdapter<BucketModel> {
  @override
  final typeId = 14;

  @override
  BucketModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BucketModel(
      name: fields[0] as String,
      rate: fields[1] as String,
      groups: (fields[2] as List).cast<GroupEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, BucketModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.rate)
      ..writeByte(2)
      ..write(obj.groups);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BucketModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class GroupModelAdapter extends TypeAdapter<GroupModel> {
  @override
  final typeId = 15;

  @override
  GroupModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GroupModel(
      achievement: fields[0] as String,
      actual: fields[1] as String,
      format: fields[2] as String,
      name: fields[3] as String,
      target: fields[4] as String,
      details: (fields[5] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, GroupModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.achievement)
      ..writeByte(1)
      ..write(obj.actual)
      ..writeByte(2)
      ..write(obj.format)
      ..writeByte(3)
      ..write(obj.name)
      ..writeByte(4)
      ..write(obj.target)
      ..writeByte(5)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GroupModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SustainabilityDetailModelAdapter
    extends TypeAdapter<SustainabilityDetailModel> {
  @override
  final typeId = 16;

  @override
  SustainabilityDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SustainabilityDetailModel(
      categoryName: fields[0] as String,
      total: fields[1] as String,
      format: fields[2] as String,
      indices: (fields[3] as List).cast<SustainabilityDetailIndexEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, SustainabilityDetailModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.categoryName)
      ..writeByte(1)
      ..write(obj.total)
      ..writeByte(2)
      ..write(obj.format)
      ..writeByte(3)
      ..write(obj.indices);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SustainabilityDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SustainabilityDetailIndexModelAdapter
    extends TypeAdapter<SustainabilityDetailIndexModel> {
  @override
  final typeId = 17;

  @override
  SustainabilityDetailIndexModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SustainabilityDetailIndexModel(
      indexName: fields[0] as String,
      target: fields[1] as String,
      result: fields[2] as String,
      resultLabel: fields[4] as String,
      achievement: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SustainabilityDetailIndexModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.indexName)
      ..writeByte(1)
      ..write(obj.target)
      ..writeByte(2)
      ..write(obj.result)
      ..writeByte(3)
      ..write(obj.achievement)
      ..writeByte(4)
      ..write(obj.resultLabel);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SustainabilityDetailIndexModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NearMissDetailModelAdapter extends TypeAdapter<NearMissDetailModel> {
  @override
  final typeId = 18;

  @override
  NearMissDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NearMissDetailModel(
      location: fields[0] as String,
      opened: (fields[1] as num).toInt(),
      closed: (fields[2] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, NearMissDetailModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.location)
      ..writeByte(1)
      ..write(obj.opened)
      ..writeByte(2)
      ..write(obj.closed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NearMissDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NearMissModelAdapter extends TypeAdapter<NearMissModel> {
  @override
  final typeId = 19;

  @override
  NearMissModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NearMissModel(
      opened: (fields[0] as num).toInt(),
      closed: (fields[1] as num).toInt(),
      details: (fields[2] as List).cast<NearMissDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, NearMissModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.opened)
      ..writeByte(1)
      ..write(obj.closed)
      ..writeByte(2)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NearMissModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AuditComplianceSummaryModelAdapter
    extends TypeAdapter<AuditComplianceSummaryModel> {
  @override
  final typeId = 20;

  @override
  AuditComplianceSummaryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AuditComplianceSummaryModel(
      organizationId: fields[0] as String,
      dailyAudits: (fields[1] as List).cast<DailyAuditComplianceEntity>(),
      otherAudits: (fields[2] as List).cast<AuditComplianceEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, AuditComplianceSummaryModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.organizationId)
      ..writeByte(1)
      ..write(obj.dailyAudits)
      ..writeByte(2)
      ..write(obj.otherAudits);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditComplianceSummaryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DailyAuditComplianceModelAdapter
    extends TypeAdapter<DailyAuditComplianceModel> {
  @override
  final typeId = 21;

  @override
  DailyAuditComplianceModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyAuditComplianceModel(
      category: fields[0] as String,
      target: fields[1] as String,
      result: fields[2] as String,
      achievement: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DailyAuditComplianceModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.category)
      ..writeByte(1)
      ..write(obj.target)
      ..writeByte(2)
      ..write(obj.result)
      ..writeByte(3)
      ..write(obj.achievement);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyAuditComplianceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AuditComplianceModelAdapter extends TypeAdapter<AuditComplianceModel> {
  @override
  final typeId = 22;

  @override
  AuditComplianceModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AuditComplianceModel(
      category: fields[0] as String,
      details: (fields[1] as List).cast<AuditComplianceDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, AuditComplianceModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.category)
      ..writeByte(1)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditComplianceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AuditComplianceDetailModelAdapter
    extends TypeAdapter<AuditComplianceDetailModel> {
  @override
  final typeId = 23;

  @override
  AuditComplianceDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AuditComplianceDetailModel(
      name: fields[0] as String,
      result: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AuditComplianceDetailModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.result);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditComplianceDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AuditFindingModelAdapter extends TypeAdapter<AuditFindingModel> {
  @override
  final typeId = 24;

  @override
  AuditFindingModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AuditFindingModel(
      order: (fields[0] as num).toInt(),
      description: fields[1] as String,
      area: fields[2] as String,
      actionPlan: fields[3] as String,
      personInCharge: fields[4] as String,
      status: fields[5] as String,
      date: fields[6] as DateTime,
      dueDate: fields[7] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, AuditFindingModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.order)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.area)
      ..writeByte(3)
      ..write(obj.actionPlan)
      ..writeByte(4)
      ..write(obj.personInCharge)
      ..writeByte(5)
      ..write(obj.status)
      ..writeByte(6)
      ..write(obj.date)
      ..writeByte(7)
      ..write(obj.dueDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditFindingModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostingMiScoreModelAdapter extends TypeAdapter<CostingMiScoreModel> {
  @override
  final typeId = 25;

  @override
  CostingMiScoreModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostingMiScoreModel(
      month: fields[0] as String,
      indexName: fields[1] as String,
      weight: fields[2] as String,
      score: fields[3] as String,
      finalScore: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CostingMiScoreModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.month)
      ..writeByte(1)
      ..write(obj.indexName)
      ..writeByte(2)
      ..write(obj.weight)
      ..writeByte(3)
      ..write(obj.score)
      ..writeByte(4)
      ..write(obj.finalScore);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostingMiScoreModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectOrganizationDetailModelAdapter
    extends TypeAdapter<CostDefectOrganizationDetailModel> {
  @override
  final typeId = 26;

  @override
  CostDefectOrganizationDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectOrganizationDetailModel(
      type: fields[0] as String,
      concp: fields[1] as String,
      pairs: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectOrganizationDetailModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.concp)
      ..writeByte(2)
      ..write(obj.pairs);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectOrganizationDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectOrganizationModelAdapter
    extends TypeAdapter<CostDefectOrganizationModel> {
  @override
  final typeId = 27;

  @override
  CostDefectOrganizationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectOrganizationModel(
      type: fields[0] as String,
      rate: fields[1] as String,
      actual: fields[2] as String,
      target: fields[3] as String,
      copq: fields[4] as String,
      details: (fields[5] as List).cast<CostDefectOrganizationDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectOrganizationModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.rate)
      ..writeByte(2)
      ..write(obj.actual)
      ..writeByte(3)
      ..write(obj.target)
      ..writeByte(4)
      ..write(obj.copq)
      ..writeByte(5)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectOrganizationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectDetailsLineModelAdapter
    extends TypeAdapter<CostDefectDetailsLineModel> {
  @override
  final typeId = 28;

  @override
  CostDefectDetailsLineModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectDetailsLineModel(
      line: fields[0] as String,
      copq: fields[1] as String,
      concp: fields[2] as String,
      achievement: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectDetailsLineModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.line)
      ..writeByte(1)
      ..write(obj.copq)
      ..writeByte(2)
      ..write(obj.concp)
      ..writeByte(3)
      ..write(obj.achievement);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectDetailsLineModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectDetailsDetailModelAdapter
    extends TypeAdapter<CostDefectDetailsDetailModel> {
  @override
  final typeId = 29;

  @override
  CostDefectDetailsDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectDetailsDetailModel(
      copq: fields[0] as String,
      concp: fields[1] as String,
      plan: fields[2] as String,
      target: fields[3] as String,
      achievement: fields[4] as String,
      lines: (fields[5] as List).cast<CostDefectDetailsLineEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectDetailsDetailModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.copq)
      ..writeByte(1)
      ..write(obj.concp)
      ..writeByte(2)
      ..write(obj.plan)
      ..writeByte(3)
      ..write(obj.target)
      ..writeByte(4)
      ..write(obj.achievement)
      ..writeByte(5)
      ..write(obj.lines);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectDetailsDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectDetailsModelAdapter
    extends TypeAdapter<CostDefectDetailsModel> {
  @override
  final typeId = 30;

  @override
  CostDefectDetailsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectDetailsModel(
      data: (fields[0] as Map).cast<String, CostDefectDetailsDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectDetailsModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectDetailsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectQcAccuracyLineModelAdapter
    extends TypeAdapter<CostDefectQcAccuracyLineModel> {
  @override
  final typeId = 31;

  @override
  CostDefectQcAccuracyLineModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectQcAccuracyLineModel(
      line: fields[0] as String,
      accuracy: fields[1] as String,
      target: fields[2] as String,
      achievement: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectQcAccuracyLineModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.line)
      ..writeByte(1)
      ..write(obj.accuracy)
      ..writeByte(2)
      ..write(obj.target)
      ..writeByte(3)
      ..write(obj.achievement);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectQcAccuracyLineModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectQcAccuracyDetailModelAdapter
    extends TypeAdapter<CostDefectQcAccuracyDetailModel> {
  @override
  final typeId = 32;

  @override
  CostDefectQcAccuracyDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectQcAccuracyDetailModel(
      accuracy: fields[0] as String,
      target: fields[1] as String,
      achievement: fields[2] as String,
      lines: (fields[3] as List).cast<CostDefectQcAccuracyLineEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectQcAccuracyDetailModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.accuracy)
      ..writeByte(1)
      ..write(obj.target)
      ..writeByte(2)
      ..write(obj.achievement)
      ..writeByte(3)
      ..write(obj.lines);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectQcAccuracyDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectQcAccuracyModelAdapter
    extends TypeAdapter<CostDefectQcAccuracyModel> {
  @override
  final typeId = 33;

  @override
  CostDefectQcAccuracyModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectQcAccuracyModel(
      data: (fields[0] as Map).cast<String, CostDefectQcAccuracyDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectQcAccuracyModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectQcAccuracyModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectQcDetectionLineModelAdapter
    extends TypeAdapter<CostDefectQcDetectionLineModel> {
  @override
  final typeId = 34;

  @override
  CostDefectQcDetectionLineModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectQcDetectionLineModel(
      line: fields[0] as String,
      aGrade: fields[1] as String,
      rework: fields[2] as String,
      achievement: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectQcDetectionLineModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.line)
      ..writeByte(1)
      ..write(obj.aGrade)
      ..writeByte(2)
      ..write(obj.rework)
      ..writeByte(3)
      ..write(obj.achievement);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectQcDetectionLineModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectQcDetectionDetailModelAdapter
    extends TypeAdapter<CostDefectQcDetectionDetailModel> {
  @override
  final typeId = 35;

  @override
  CostDefectQcDetectionDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectQcDetectionDetailModel(
      aGrade: fields[0] as String,
      rework: fields[1] as String,
      target: fields[2] as String,
      achievement: fields[3] as String,
      lines: (fields[4] as List).cast<CostDefectQcDetectionLineEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectQcDetectionDetailModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.aGrade)
      ..writeByte(1)
      ..write(obj.rework)
      ..writeByte(2)
      ..write(obj.target)
      ..writeByte(3)
      ..write(obj.achievement)
      ..writeByte(4)
      ..write(obj.lines);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectQcDetectionDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class CostDefectQcDetectionModelAdapter
    extends TypeAdapter<CostDefectQcDetectionModel> {
  @override
  final typeId = 36;

  @override
  CostDefectQcDetectionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CostDefectQcDetectionModel(
      data: (fields[0] as Map)
          .cast<String, CostDefectQcDetectionDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, CostDefectQcDetectionModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CostDefectQcDetectionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AccidentsDetailModelAdapter extends TypeAdapter<AccidentsDetailModel> {
  @override
  final typeId = 37;

  @override
  AccidentsDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AccidentsDetailModel(
      location: fields[0] as String,
      medium: (fields[1] as num).toInt(),
      serious: (fields[2] as num).toInt(),
      fatality: (fields[3] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, AccidentsDetailModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.location)
      ..writeByte(1)
      ..write(obj.medium)
      ..writeByte(2)
      ..write(obj.serious)
      ..writeByte(3)
      ..write(obj.fatality);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccidentsDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AccidentsSummaryModelAdapter extends TypeAdapter<AccidentsSummaryModel> {
  @override
  final typeId = 38;

  @override
  AccidentsSummaryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AccidentsSummaryModel(
      medium: (fields[0] as num).toInt(),
      serious: (fields[1] as num).toInt(),
      fatality: (fields[2] as num).toInt(),
      details: (fields[3] as List).cast<AccidentsDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, AccidentsSummaryModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.medium)
      ..writeByte(1)
      ..write(obj.serious)
      ..writeByte(2)
      ..write(obj.fatality)
      ..writeByte(3)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccidentsSummaryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AccidentsDetailL2ModelAdapter
    extends TypeAdapter<AccidentsDetailL2Model> {
  @override
  final typeId = 39;

  @override
  AccidentsDetailL2Model read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AccidentsDetailL2Model(
      no: (fields[0] as num).toInt(),
      caseId: fields[1] as String,
      occuredDate: fields[2] as String,
      caseDescription: fields[3] as String,
      location: fields[4] as String,
      type: fields[5] as String,
      personInvolve: fields[6] as String,
      status: fields[7] as String,
      updates: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AccidentsDetailL2Model obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.no)
      ..writeByte(1)
      ..write(obj.caseId)
      ..writeByte(2)
      ..write(obj.occuredDate)
      ..writeByte(3)
      ..write(obj.caseDescription)
      ..writeByte(4)
      ..write(obj.location)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.personInvolve)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.updates);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccidentsDetailL2ModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnTimeProductionModelAdapter extends TypeAdapter<OnTimeProductionModel> {
  @override
  final typeId = 40;

  @override
  OnTimeProductionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnTimeProductionModel(
      name: fields[0] as String,
      rate: fields[1] as String,
      result: fields[2] as String,
      plan: fields[3] as String,
      issues: (fields[4] as List).cast<OnTimeProductionIssueEntity>(),
      details: (fields[5] as List).cast<OnTimeProductionDetailEntity>(),
    );
  }

  @override
  void write(BinaryWriter writer, OnTimeProductionModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.rate)
      ..writeByte(2)
      ..write(obj.result)
      ..writeByte(3)
      ..write(obj.plan)
      ..writeByte(4)
      ..write(obj.issues)
      ..writeByte(5)
      ..write(obj.details);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnTimeProductionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnTimeProductionDetailModelAdapter
    extends TypeAdapter<OnTimeProductionDetailModel> {
  @override
  final typeId = 41;

  @override
  OnTimeProductionDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnTimeProductionDetailModel(
      name: fields[0] as String,
      result: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OnTimeProductionDetailModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.result);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnTimeProductionDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnTimeProductionIssueModelAdapter
    extends TypeAdapter<OnTimeProductionIssueModel> {
  @override
  final typeId = 42;

  @override
  OnTimeProductionIssueModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnTimeProductionIssueModel(
      no: fields[0] as String,
      caseId: fields[1] as String,
      rate: fields[2] as String,
      pairs: fields[3] as String,
      status: fields[4] as String,
      issueDesc: fields[5] as String,
      resolution: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OnTimeProductionIssueModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.no)
      ..writeByte(1)
      ..write(obj.caseId)
      ..writeByte(2)
      ..write(obj.rate)
      ..writeByte(3)
      ..write(obj.pairs)
      ..writeByte(4)
      ..write(obj.status)
      ..writeByte(5)
      ..write(obj.issueDesc)
      ..writeByte(6)
      ..write(obj.resolution);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnTimeProductionIssueModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NearMissDetailsModelAdapter extends TypeAdapter<NearMissDetailsModel> {
  @override
  final typeId = 43;

  @override
  NearMissDetailsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NearMissDetailsModel(
      no: (fields[0] as num).toInt(),
      caseId: fields[1] as String,
      occuredDate: fields[2] as String,
      caseDescription: fields[3] as String,
      location: fields[4] as String,
      type: fields[5] as String,
      personInvolve: fields[6] as String,
      status: fields[7] as String,
      updates: fields[8] as String,
      deadline: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, NearMissDetailsModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.no)
      ..writeByte(1)
      ..write(obj.caseId)
      ..writeByte(2)
      ..write(obj.occuredDate)
      ..writeByte(3)
      ..write(obj.caseDescription)
      ..writeByte(4)
      ..write(obj.location)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.personInvolve)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.updates)
      ..writeByte(9)
      ..write(obj.deadline);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NearMissDetailsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AuditComplianceDetailedModelAdapter
    extends TypeAdapter<AuditComplianceDetailedModel> {
  @override
  final typeId = 44;

  @override
  AuditComplianceDetailedModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AuditComplianceDetailedModel(
      order: (fields[0] as num).toInt(),
      date: fields[1] as String,
      description: fields[2] as String,
      area: fields[3] as String,
      actionPlan: fields[4] as String,
      personInCharge: fields[5] as String,
      dueDate: fields[6] as String,
      actionStatus: fields[7] as String,
      photoUrl: fields[8] as String,
      category: fields[9] as String,
      type: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AuditComplianceDetailedModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.order)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.area)
      ..writeByte(4)
      ..write(obj.actionPlan)
      ..writeByte(5)
      ..write(obj.personInCharge)
      ..writeByte(6)
      ..write(obj.dueDate)
      ..writeByte(7)
      ..write(obj.actionStatus)
      ..writeByte(8)
      ..write(obj.photoUrl)
      ..writeByte(9)
      ..write(obj.category)
      ..writeByte(10)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditComplianceDetailedModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TargetModelAdapter extends TypeAdapter<TargetModel> {
  @override
  final typeId = 45;

  @override
  TargetModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TargetModel(
      organizationId: fields[0] as String,
      periodMonth: fields[1] as String,
      category: fields[2] as String,
      targetName: fields[3] as String,
      yearTarget: fields[4] as num,
      monthTarget: fields[5] as num,
    );
  }

  @override
  void write(BinaryWriter writer, TargetModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.organizationId)
      ..writeByte(1)
      ..write(obj.periodMonth)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.targetName)
      ..writeByte(4)
      ..write(obj.yearTarget)
      ..writeByte(5)
      ..write(obj.monthTarget);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TargetModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
