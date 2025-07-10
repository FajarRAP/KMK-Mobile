import 'package:kmk/features/health_and_safety/accidents/domain/entities/detail_entitiy.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/repositories/accidents_repository.dart';

class GetDetailsUsecase {
  final AccidentsRepository accidentsRepository;

  const GetDetailsUsecase(this.accidentsRepository);

  Future<List<DetailEntitiy>> execute(int orgId) async {
    return await accidentsRepository.getDetails(orgId);
  }
}
