import 'package:hive_ce/hive.dart';

import 'group_model.dart';
import '../../domain/entities/bucket_entity.dart';

class BucketModel extends BucketEntity with HiveObjectMixin {
  BucketModel({
    required super.name,
    required super.rate,
    required super.groups,
  });

  factory BucketModel.fromJson(Map<String, dynamic> json) {
    final groups = List<Map<String, dynamic>>.from(json['groups']);

    return BucketModel(
      name: json['bucketName'],
      rate: json['rate'],
      groups: groups.map((e) => GroupModel.fromJson(e).toEntity()).toList(),
    );
  }

  factory BucketModel.fromEntity(BucketEntity entity) {
    return BucketModel(
      name: entity.name,
      rate: entity.rate,
      groups: entity.groups.map((e) => GroupModel.fromEntity(e)).toList(),
    );
  }

  BucketEntity toEntity() {
    return BucketEntity(
      name: name,
      rate: rate,
      groups: groups,
    );
  }
}
