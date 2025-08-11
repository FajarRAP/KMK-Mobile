import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/data/models/setting_ratio_model.dart';

abstract class SettingRatioRemoteDataSource {
  Future<Either<Failure, SettingRatioModel>> getSettingRatioByOrganizationId(
    String orgId,
  );
  Future<Either<Failure, SettingRatioModel>> getSettingRatioByBuilding(
    String orgId,
    String building,
  );
}

class ProductionRemoteDataSourceImpl extends SettingRatioRemoteDataSource {
  @override
  Future<Either<Failure, SettingRatioModel>> getSettingRatioByBuilding(
    String orgId,
    String building,
  ) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, SettingRatioModel>> getSettingRatioByOrganizationId(
    String orgId,
  ) {
    throw UnimplementedError();
  }
}
