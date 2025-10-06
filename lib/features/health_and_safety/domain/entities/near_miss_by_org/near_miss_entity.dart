import 'package:equatable/equatable.dart';

import 'near_miss_detail_entity.dart';

class NearMissEntity extends Equatable{
  const NearMissEntity({
    required this.opened,
    required this.closed,
    required this.details,
  });

  final int opened;
  final int closed;
  final List<NearMissDetailEntity> details;
  
  @override
  List<Object?> get props => [opened, closed, details];
}
