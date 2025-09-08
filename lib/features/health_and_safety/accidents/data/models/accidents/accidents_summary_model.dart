import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_summary_entity.dart';

part 'accidents_summary_model.g.dart';

@JsonSerializable()
class AccidentsSummaryModel {
  @JsonKey(name: "medium")
  final int? medium;
  @JsonKey(name: "serious")
  final int? serious;
  @JsonKey(name: "fatality")
  final int? fatality;
  @JsonKey(name: "details")
  final List<AccidentsSummaryModel>? details;
  @JsonKey(name: "location")
  final String? location;

  AccidentsSummaryModel({
    this.medium,
    this.serious,
    this.fatality,
    this.details,
    this.location,
  });

  factory AccidentsSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AccidentsSummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccidentsSummaryModelToJson(this);

  AccidentsSummaryEntity toEntity() => AccidentsSummaryEntity(
    medium: medium ?? 0,
    serious: serious ?? 0,
    fatality: fatality ?? 0,
    details: details?.map((e) => e.toEntity()).toList() ?? [],
    location: location ?? '',
  );
}
