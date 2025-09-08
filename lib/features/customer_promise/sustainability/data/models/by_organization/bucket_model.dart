import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/by_organization/bucket_entity.dart';
import 'group_model.dart';

part 'bucket_model.g.dart';

@JsonSerializable(explicitToJson: true)
class BucketModel {
  final String bucketName;
  final String rate;
  final List<GroupModel> groups;

  BucketModel({
    required this.bucketName,
    required this.rate,
    required this.groups,
  });

  factory BucketModel.fromJson(Map<String, dynamic> json) =>
      _$BucketModelFromJson(json);

  Map<String, dynamic> toJson() => _$BucketModelToJson(this);

  BucketEntity toEntity() {
    return BucketEntity(
      bucketName: bucketName,
      rate: rate,
      groups: groups.map((e) => e.toEntity()).toList(),
    );
  }
}
