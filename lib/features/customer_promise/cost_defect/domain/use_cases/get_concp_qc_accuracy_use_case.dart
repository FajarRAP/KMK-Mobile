import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_qc_data_accuracy/concp_qc_data_accuracy_entity.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/cost_defect_repository.dart';

class GetConcpQcAccuracyUseCase
    implements UseCase<ConcpQcDataAccuracyEntity, GetDataByOrganizationParams> {
  @override
  Future<Either<Failure, ConcpQcDataAccuracyEntity>> call(
      GetDataByOrganizationParams params) async {
    return await injection<CostDefectRepository>().getConcpQcAccuracy(params);
  }
}
