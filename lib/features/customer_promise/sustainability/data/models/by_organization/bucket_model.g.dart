// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bucket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BucketModel _$BucketModelFromJson(Map<String, dynamic> json) => BucketModel(
  bucketName: json['bucketName'] as String,
  rate: json['rate'] as String,
  groups: (json['groups'] as List<dynamic>)
      .map((e) => GroupModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BucketModelToJson(BucketModel instance) =>
    <String, dynamic>{
      'bucketName': instance.bucketName,
      'rate': instance.rate,
      'groups': instance.groups.map((e) => e.toJson()).toList(),
    };
