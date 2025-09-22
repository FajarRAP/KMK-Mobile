import 'dart:convert';
import 'dart:developer';

import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_detail/concp_detail_entity.dart';

import 'concp_detail_building_model.dart';

class ConcpDetailModel {
  List<Map<String, ConcpDetailBuildingModel>> data;

  ConcpDetailModel({
    required this.data,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data.map((map) {
        return map.map((key, val) => MapEntry(key, val.toMap()));
      }).toList(),
    };
  }

  factory ConcpDetailModel.fromMap(Map<String, dynamic> map) {
    final rawList = (map['data'] as List<dynamic>);
    log('rawList: $rawList');
    final List<Map<String, ConcpDetailBuildingModel>> parsed =
        rawList.map((raw) {
      final rawMap = raw as Map<String, dynamic>;
      return rawMap.map((key, val) {
        return MapEntry(key, ConcpDetailBuildingModel.fromMap(val));
      });
    }).toList();

    return ConcpDetailModel(data: parsed);
  }

  String toJson() => json.encode(toMap());

  factory ConcpDetailModel.fromJson(String source) =>
      ConcpDetailModel.fromMap(json.decode(source) as Map<String, dynamic>);

  ConcpDetailEntity toEntity() {
    final entityData = data.map((map) {
      return map.map((key, val) {
        return MapEntry(key, val.toEntity());
      });
    }).toList();

    return ConcpDetailEntity(data: entityData);
  }
}
