import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/entities/setting_ratio_entity.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/repositories/setting_ratio_repository.dart';

class GetSettingRatioByBuilding {
  final SettingRatioRepository settingRatioRepository;

  GetSettingRatioByBuilding({required this.settingRatioRepository});

  Future<Either<Failure, SettingRatioEntity>> call(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) async {
    final eitherResult = await settingRatioRepository.getSettingRatioByBuilding(
      accessToken,
      orgId,
      startDate,
      endDate,
      building,
    );

    return eitherResult.fold(
      (failure) => Left(failure),
      (buildings) => Right(SettingRatioEntity(buildings: buildings)),
    );
  }
}
