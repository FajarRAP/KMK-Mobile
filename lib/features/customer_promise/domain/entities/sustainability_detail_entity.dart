import 'package:equatable/equatable.dart';

import 'sustainability_detail_index_entity.dart';

class SustainabilityDetailEntity extends Equatable {
  const SustainabilityDetailEntity({
    required this.categoryName,
    required this.total,
    required this.format,
    required this.indices,
  });

  final String categoryName;
  final String total;
  final String format;
  final List<SustainabilityDetailIndexEntity> indices;

  @override
  List<Object?> get props => [categoryName, total, format, indices];
}
