import '../../../domain/entities/near_miss_by_org/near_miss_detail_entity.dart';

class NearMissDetailModel extends NearMissDetailEntity {
  const NearMissDetailModel({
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

  NearMissDetailEntity toEntity() {
    return NearMissDetailEntity(
      location: location,
      opened: opened,
      closed: closed,
    );
  }
}
