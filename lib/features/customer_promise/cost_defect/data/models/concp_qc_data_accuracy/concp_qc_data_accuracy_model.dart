import 'dart:convert';

import 'package:kmk/features/customer_promise/cost_defect/data/models/concp_qc_data_accuracy/concp_qc_data_accuracy_building_model.dart';
import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_qc_data_accuracy/concp_qc_data_accuracy_entity.dart';

class ConcpQcDataAccuracyModel {
  List<Map<String, ConcpQcDataAccuracyBuildingModel>> data;

  ConcpQcDataAccuracyModel({
    required this.data,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data.map((map) {
        return map.map((key, val) => MapEntry(key, val.toMap()));
      }).toList(),
    };
  }

  factory ConcpQcDataAccuracyModel.fromMap(Map<String, dynamic> map) {
    final rawList = (map['data'] as List<dynamic>);
    final parsed = rawList.map((raw) {
      final rawMap = raw as Map<String, dynamic>;
      return rawMap.map((key, val) {
        return MapEntry(key, ConcpQcDataAccuracyBuildingModel.fromMap(val));
      });
    }).toList();

    return ConcpQcDataAccuracyModel(data: parsed);
  }

  String toJson() => json.encode(toMap());

  factory ConcpQcDataAccuracyModel.fromJson(String source) =>
      ConcpQcDataAccuracyModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  ConcpQcDataAccuracyEntity toEntity() {
    final entityData = data.map((map) {
      return map.map((key, val) {
        return MapEntry(key, val.toEntity());
      });
    }).toList();

    return ConcpQcDataAccuracyEntity(data: entityData);
  }
}
