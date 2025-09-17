import 'package:equatable/equatable.dart';

import 'group_entity.dart';

class BucketEntity extends Equatable {
  const BucketEntity({
    required this.name,
    required this.rate,
    required this.groups,
  });

  final String name;
  final String rate;
  final List<GroupEntity> groups;

  @override
  List<Object?> get props => [name, rate, groups];
}
