import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/summary_dashboard_entity.dart';
import 'summary_dashboard_model.dart';

part 'summary_dashboard_response_model.g.dart';

@JsonSerializable()
class SummaryDashboardResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<SummaryDashboardModel>? data;

  SummaryDashboardResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory SummaryDashboardResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SummaryDashboardResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SummaryDashboardResponseModelToJson(this);
}
