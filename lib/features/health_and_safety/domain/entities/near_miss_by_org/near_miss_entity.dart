import 'package:equatable/equatable.dart';

import 'near_miss_detail_entity.dart';

class NearMissEntity extends Equatable {
  const NearMissEntity({
    required this.opened,
    required this.closed,
    required this.details,
  });

  factory NearMissEntity.empty(String organizationId) {
    switch (organizationId.toLowerCase()) {
      case 'k1':
        return NearMissEntity(opened: 0, closed: 0, details: [
          NearMissDetailEntity.empty('Main Office'),
          NearMissDetailEntity.empty('D1'),
          NearMissDetailEntity.empty('D2'),
          NearMissDetailEntity.empty('D3'),
          NearMissDetailEntity.empty('D4'),
          NearMissDetailEntity.empty('D5'),
          NearMissDetailEntity.empty('D7'),
          NearMissDetailEntity.empty('Others'),
        ]);
      case 'k6':
        return NearMissEntity(opened: 0, closed: 0, details: [
          NearMissDetailEntity.empty('Main Office'),
          NearMissDetailEntity.empty('T1'),
          NearMissDetailEntity.empty('T2'),
          NearMissDetailEntity.empty('Others'),
        ]);
      default:
        return const NearMissEntity(opened: 0, closed: 0, details: []);
    }
  }

  final int opened;
  final int closed;
  final List<NearMissDetailEntity> details;

  @override
  List<Object?> get props => [opened, closed, details];
}
