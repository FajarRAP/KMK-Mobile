// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_details_detail_entity.dart';
import '../../domain/entities/cost_defect_details_entity.dart';
import 'cost_defect_details_detail_model.dart';

class CostDefectDetailsModel extends CostDefectDetailsEntity
    with HiveObjectMixin {
  CostDefectDetailsModel({required super.data});

  factory CostDefectDetailsModel.fromMap(Map<String, dynamic> map) {
    final parsedData = <String, CostDefectDetailsDetailModel>{};

    map.forEach(
      (key, value) {
        log('key aa: $key');
        log('key value: $value');

        parsedData[key] = CostDefectDetailsDetailModel.fromMap(value);
      },
    );

    log('parsedData value: $parsedData');

    return CostDefectDetailsModel(data: parsedData);
  }

  factory CostDefectDetailsModel.fromEntity(CostDefectDetailsEntity entity) {
    final parsedData = <String, CostDefectDetailsDetailModel>{};

    entity.data.forEach(
      (key, value) {
        parsedData[key] = CostDefectDetailsDetailModel.fromEntity(value);
      },
    );

    return CostDefectDetailsModel(data: parsedData);
  }

  CostDefectDetailsEntity toEntity() {
    final parsedData = <String, CostDefectDetailsDetailEntity>{};

    data.forEach(
      (key, value) {
        parsedData[key] = (value as CostDefectDetailsDetailModel).toEntity();
      },
    );

    return CostDefectDetailsEntity(data: parsedData);
  }
}
