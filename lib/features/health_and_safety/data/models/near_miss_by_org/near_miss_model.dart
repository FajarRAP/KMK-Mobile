import 'package:hive_ce/hive.dart';

import '../../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import 'near_miss_detail_model.dart';

class NearMissModel extends NearMissEntity with HiveObjectMixin {
  NearMissModel({
    required super.opened,
    required super.closed,
    required super.details,
  });

  factory NearMissModel.fromJson(Map<String, dynamic> json) {
    final nearMissDetails = List<Map<String, dynamic>>.from(json['details']);

    return NearMissModel(
      opened: json['opened'],
      closed: json['closed'],
      details: nearMissDetails
          .map((e) => NearMissDetailModel.fromJson(e).toEntity())
          .toList(),
    );
  }

  factory NearMissModel.fromEntity(NearMissEntity entity) {
    return NearMissModel(
      opened: entity.opened,
      closed: entity.closed,
      details: entity.details.map(NearMissDetailModel.fromEntity).toList(),
    );
  }

  NearMissEntity toEntity() {
    return NearMissEntity(
      opened: opened,
      closed: closed,
      details: details,
    );
  }
}
