// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_summary_entity.dart';

class AccidentsDataEntity {
  final AccidentsSummaryEntity summary;
  final ThresholdColor? color;

  AccidentsDataEntity({required this.summary, this.color});
}
