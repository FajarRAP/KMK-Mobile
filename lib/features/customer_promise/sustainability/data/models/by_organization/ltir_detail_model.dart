import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/by_organization/ltir_detail_entity.dart';

part 'ltir_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LtirDetailModel {
  final String total;
  final String medium;
  final String serious;
  @JsonKey(name: 'totalworkinghours')
  final String totalWorkingHours;

  LtirDetailModel({
    required this.total,
    required this.medium,
    required this.serious,
    required this.totalWorkingHours,
  });

  factory LtirDetailModel.fromJson(Map<String, dynamic> json) =>
      _$LtirDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$LtirDetailModelToJson(this);

  LtirDetailEntity toEntity() {
    return LtirDetailEntity(
      total: total,
      medium: medium,
      serious: serious,
      totalWorkingHours: totalWorkingHours,
    );
  }
}
