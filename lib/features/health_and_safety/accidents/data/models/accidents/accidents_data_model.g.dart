// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accidents_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccidentsDataModel _$AccidentsDataModelFromJson(Map<String, dynamic> json) =>
    AccidentsDataModel(
      summary: json['summary'] == null
          ? null
          : AccidentsSummaryModel.fromJson(
              json['summary'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AccidentsDataModelToJson(AccidentsDataModel instance) =>
    <String, dynamic>{'summary': instance.summary};
