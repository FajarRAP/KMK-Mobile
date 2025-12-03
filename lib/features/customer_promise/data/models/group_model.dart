import 'package:hive_ce/hive.dart';

import '../../domain/entities/group_entity.dart';

class GroupModel extends GroupEntity with HiveObjectMixin {
  GroupModel({
    required super.achievement,
    required super.actual,
    required super.format,
    required super.name,
    required super.target,
    required super.details,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    final details = Map<String, dynamic>.from(
      json['detail'] is List ? {} : json['detail'],
    );

    return GroupModel(
      achievement: json['achievement'],
      actual: json['actual'],
      format: json['format'],
      name: json['groupName'],
      target: json['target'],
      details: details.entries.map((e) => '${e.value}').toList(),
    );
  }

  factory GroupModel.fromEntity(GroupEntity entity) {
    return GroupModel(
      achievement: entity.achievement,
      actual: entity.actual,
      format: entity.format,
      name: entity.name,
      target: entity.target,
      details: entity.details,
    );
  }

  GroupEntity toEntity() {
    return GroupEntity(
      achievement: achievement,
      actual: actual,
      format: format,
      name: name,
      target: target,
      details: details,
    );
  }
}
