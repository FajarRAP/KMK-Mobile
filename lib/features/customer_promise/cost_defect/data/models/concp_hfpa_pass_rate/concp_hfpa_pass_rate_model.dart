import 'dart:convert';

import 'package:kmk/features/customer_promise/cost_defect/data/models/concp_hfpa_pass_rate/concp_hfpa_pass_rate_building_model.dart';
import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_hfpa_pass_rate/concp_hfpa_pass_rate_entity.dart';

class ConcpHfpaPassRateModel {
  List<Map<String, ConcpHfpaPassRateBuildingModel>> data;

  ConcpHfpaPassRateModel({
    required this.data,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data.map((map) {
        return map.map((key, val) => MapEntry(key, val.toMap()));
      }).toList(),
    };
  }

  factory ConcpHfpaPassRateModel.fromMap(Map<String, dynamic> map) {
    final rawList = (map['data'] as List<dynamic>);
    final parsed = rawList.map((raw) {
      final rawMap = raw as Map<String, dynamic>;
      return rawMap.map((key, val) {
        return MapEntry(key, ConcpHfpaPassRateBuildingModel.fromMap(val));
      });
    }).toList();

    return ConcpHfpaPassRateModel(data: parsed);
  }

  String toJson() => json.encode(toMap());

  factory ConcpHfpaPassRateModel.fromJson(String source) =>
      ConcpHfpaPassRateModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  ConcpHfpaPassRateEntity toEntity() {
    final entityData = data.map((map) {
      return map.map((key, val) {
        return MapEntry(key, val.toEntity());
      });
    }).toList();

    return ConcpHfpaPassRateEntity(data: entityData);
  }
}
