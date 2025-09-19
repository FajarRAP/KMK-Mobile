// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../domain/entities/detail_entity.dart';

class DetailModel {
  DetailModel({
    required this.name,
    required this.result,
  });

  final String name;
  final String result;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'result': result,
    };
  }

  factory DetailModel.fromMap(Map<String, dynamic> map) {
    return DetailModel(
      name: map['name'] as String,
      result: map['result'] as String,
    );
  }

  DetailEntity toEntity() {
    return DetailEntity(name: name, result: result);
  }
}
