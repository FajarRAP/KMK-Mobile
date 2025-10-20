import 'package:hive_ce/hive.dart';

import '../../../domain/entities/near_miss_by_org/near_miss_detail_entity.dart';

class NearMissDetailModel extends NearMissDetailEntity with HiveObjectMixin {
  NearMissDetailModel({
    required super.location,
    required super.opened,
    required super.closed,
  });

  factory NearMissDetailModel.fromJson(Map<String, dynamic> json) {
    return NearMissDetailModel(
      location: json['location'],
      opened: json['opened'],
      closed: json['closed'],
    );
  }

  factory NearMissDetailModel.fromEntity(NearMissDetailEntity entity) {
    return NearMissDetailModel(
      location: entity.location,
      opened: entity.opened,
      closed: entity.closed,
    );
  }

  NearMissDetailEntity toEntity() {
    return NearMissDetailEntity(
      location: location,
      opened: opened,
      closed: closed,
    );
  }
}
