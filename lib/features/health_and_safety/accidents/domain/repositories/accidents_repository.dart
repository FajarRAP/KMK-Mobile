import 'package:kmk/features/health_and_safety/accidents/data/models/summary_model.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/detail_entitiy.dart';

abstract class AccidentsRepository {
  Future<Summary> getSummary(int orgId);
  Future<List<DetailEntitiy>> getDetails(int orgId);
}
