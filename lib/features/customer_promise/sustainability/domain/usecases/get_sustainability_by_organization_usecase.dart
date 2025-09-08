import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/by_organization/sustainability_by_organization_entity.dart';
import '../repositories/sustainability_repository.dart';
import 'assign_color_usecase.dart';
import 'reorder_buckets_usecase.dart';
import 'reorder_groups_usecase%20.dart';

class GetSustainabilityByOrganizationUseCase {
  final SustainabilityRepository sustainabilityRepository;
  final AssignColorUseCase assignColorUseCase;
  final ReorderBucketsUseCase reorderBucketsUseCase;
  final ReorderGroupsUseCase reorderGroupsUsecase;

  GetSustainabilityByOrganizationUseCase({
    required this.sustainabilityRepository,
    required this.assignColorUseCase,
    required this.reorderBucketsUseCase,
    required this.reorderGroupsUsecase,
  });

  Future<Either<Failure, SustainabilityByOrganizationEntity>> call(
    GetDataByOrganizationParams getDataByOrganizationParams,
    ThresholdParams thresholdParams,
  ) async {
    final sustainability = await sustainabilityRepository
        .getSustainabilityByOrganization(getDataByOrganizationParams);
    final sustainabilityThresholds = await sustainabilityRepository
        .getSustainabilityThreshold(thresholdParams);

    return sustainability.fold(
      (failure) => Left(Failure(message: failure.message)),
      (data) {
        return sustainabilityThresholds.fold(
          (failure) => Left(Failure(message: failure.message)),
          (thresholds) {
            // Get sustainability threshold
            final sustainabilityThreshold = thresholds.firstWhere(
              (threshold) => threshold.thresholdName == 'Sustainability',
              orElse: () => thresholds.first,
            );
            // Assign color to sustainability bucket
            final sustainabilityWithColor = assignColorUseCase.call(
              sustainabilityThreshold,
              data.sustainabilityIndex,
            );

            // Assign color to each bucket and group
            final bucketsWithColor = data.buckets.map((bucket) {
              // Get threshold for each bucket
              final bucketThreshold = thresholds.firstWhere(
                (threshold) => threshold.thresholdName == bucket.bucketName,
                orElse: () => thresholds.first,
              );
              // Assign color to each bucket
              final bucketColor = assignColorUseCase.call(
                bucketThreshold,
                bucket.rate,
              );

              // Assign color to each group in the bucket
              final groupsWithColor = bucket.groups.map((group) {
                // Get threshold for each group
                final groupThreshold = thresholds.firstWhere(
                  (threshold) => threshold.thresholdName == group.groupName,
                  orElse: () => thresholds.first,
                );
                // Assign color to each group
                final groupColor = assignColorUseCase.call(
                  groupThreshold,
                  group.achievement,
                );
                return group.copyWith(color: groupColor);
              }).toList();

              // Reorder group list
              final reorderGroups = reorderGroupsUsecase.call(
                bucket,
                groupsWithColor,
              );

              return bucket.copyWith(color: bucketColor, groups: reorderGroups);
            }).toList();

            // Reorder bucket list
            final reorderBuckets = reorderBucketsUseCase.call(bucketsWithColor);

            return Right(
              data.copyWith(
                buckets: reorderBuckets,
                color: sustainabilityWithColor,
              ),
            );
          },
        );
      },
    );
  }

  // return await sustainabilityRepository.getSustainabilityByOrganization(
  //   params,
  // );
}
