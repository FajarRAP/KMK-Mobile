import 'package:equatable/equatable.dart';

import '../../../../core/shared/shared_methods.dart';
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

  double get totalResult =>
      indices.fold<double>(0, (prev, e) => prev + e.result.toDouble);
  double get totalTarget =>
      indices.fold<double>(0, (prev, e) => prev + e.target.toDouble);
  double get achievement =>
      totalTarget == 0 ? 0 : (totalResult / totalTarget) * 100;

  @override
  List<Object?> get props => [categoryName, total, format, indices];
}
