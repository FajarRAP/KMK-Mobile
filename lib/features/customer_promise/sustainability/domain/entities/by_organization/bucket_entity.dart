// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'group_entity.dart';

class BucketEntity {
  final String bucketName;
  final String rate;
  final List<GroupEntity> groups;
  final String? color;

  BucketEntity({
    required this.bucketName,
    required this.rate,
    required this.groups,
    this.color,
  });

  BucketEntity copyWith({
    String? bucketName,
    String? rate,
    List<GroupEntity>? groups,
    String? color,
  }) {
    return BucketEntity(
      bucketName: bucketName ?? this.bucketName,
      rate: rate ?? this.rate,
      groups: groups ?? this.groups,
      color: color ?? this.color,
    );
  }
}
