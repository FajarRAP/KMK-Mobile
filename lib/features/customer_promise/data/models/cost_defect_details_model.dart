// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import '../../domain/entities/cost_defect_details_entity.dart';
import 'cost_defect_details_detail_model.dart';

class CostDefectDetailsModel extends CostDefectDetailsEntity {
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
}
