import 'group_model.dart';
import '../../domain/entities/bucket_entity.dart';

class BucketModel extends BucketEntity {
  const BucketModel({
    required super.name,
    required super.rate,
    required super.groups,
  });

  factory BucketModel.fromJson(Map<String, dynamic> json) {
    final groups = List<Map<String, dynamic>>.from(json['groups']);

    return BucketModel(
      name: json['bucketName'],
      rate: json['rate'],
      groups: groups.map((e) => GroupModel.fromJson(e).toEntity()).toList(),
    );
  }

  BucketEntity toEntity() {
    return BucketEntity(
      name: name,
      rate: rate,
      groups: groups,
    );
  }
}
