import 'package:equatable/equatable.dart';

class CostDefectOrganizationDetailEntity extends Equatable {
  const CostDefectOrganizationDetailEntity({
    required this.type,
    required this.concp,
    required this.pairs,
  });

  factory CostDefectOrganizationDetailEntity.empty(String type) {
    return CostDefectOrganizationDetailEntity(
      type: type,
      concp: '0',
      pairs: '0',
    );
  }

  final String type;
  final String concp;
  final String pairs;

  @override
  List<Object?> get props => [type, concp, pairs];
}
