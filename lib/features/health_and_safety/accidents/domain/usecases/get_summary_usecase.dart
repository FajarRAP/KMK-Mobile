import 'package:kmk/features/health_and_safety/accidents/data/models/summary_model.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/repositories/accidents_repository.dart';

class GetSummaryUsecase {
  final AccidentsRepository accidentsRepository;

  const GetSummaryUsecase(this.accidentsRepository);

  Future<Summary> execute(int orgId) async {
    return await accidentsRepository.getSummary(orgId);
  }
}
