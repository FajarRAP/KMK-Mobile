import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/health_and_safety/accidents/data/models/accidents/accidents_summary_model.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_data_entity.dart';

import '../../../domain/entities/accidents_summary_entity.dart';

part 'accidents_data_model.g.dart';

@JsonSerializable()
class AccidentsDataModel {
  @JsonKey(name: "summary")
  final AccidentsSummaryModel? summary;

  AccidentsDataModel({this.summary});

  factory AccidentsDataModel.fromJson(Map<String, dynamic> json) =>
      _$AccidentsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccidentsDataModelToJson(this);

  AccidentsDataEntity toEntity() => AccidentsDataEntity(
    summary:
        summary?.toEntity() ??
        AccidentsSummaryEntity(
          medium: 0,
          serious: 0,
          fatality: 0,
          details: [],
          location: '',
        ),
  );
}
