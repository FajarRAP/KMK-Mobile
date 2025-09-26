import 'near_miss_detail_entity.dart';

class NearMissEntity {
  const NearMissEntity({
    required this.opened,
    required this.closed,
    required this.details,
  });

  final int opened;
  final int closed;
  final List<NearMissDetailEntity> details;
}
