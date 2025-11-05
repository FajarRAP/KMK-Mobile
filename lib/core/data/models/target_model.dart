import 'package:hive_ce/hive.dart';

import '../../domain/entities/target_entity.dart';

class TargetModel extends TargetEntity with HiveObjectMixin {
  TargetModel({
    required super.organizationId,
    required super.periodMonth,
    required super.category,
    required super.targetName,
    required super.yearTarget,
    required super.monthTarget,
  });

  factory TargetModel.fromJson(Map<String, dynamic> json) {
    return TargetModel(
      organizationId: json['orgId'],
      periodMonth: json['periodMonth'],
      category: json['category'],
      targetName: json['targetName'],
      yearTarget: json['yearTarget'],
      monthTarget: json['monthTarget'],
    );
  }

  factory TargetModel.fromEntity(TargetEntity entity) {
    return TargetModel(
      organizationId: entity.organizationId,
      periodMonth: entity.periodMonth,
      category: entity.category,
      targetName: entity.targetName,
      yearTarget: entity.yearTarget,
      monthTarget: entity.monthTarget,
    );
  }

  TargetEntity toEntity() {
    return TargetEntity(
      organizationId: organizationId,
      periodMonth: periodMonth,
      category: category,
      targetName: targetName,
      yearTarget: yearTarget,
      monthTarget: monthTarget,
    );
  }
}
