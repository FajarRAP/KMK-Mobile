import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../../domain/usecases/get_accidents_by_organization_use_case.dart';
import '../models/accidents_by_organization/accidents_summary_model.dart';
import '../models/audit_compliance_summary_model.dart';
import '../models/audit_finding_model.dart';
import '../models/near_miss_by_org/near_miss_model.dart';

abstract interface class HealthSafetyLocalDataSource {
  Future<void> cacheNearMiss(
      FetchNearMissUseCaseParams params, NearMissEntity entity);
  Future<NearMissEntity> getNearMiss(FetchNearMissUseCaseParams params);
  Future<void> cacheAuditCompliance(FetchAuditComplianceUseCaseParams params,
      AuditComplianceSummaryEntity entity);
  Future<AuditComplianceSummaryEntity> getAuditCompliance(
      FetchAuditComplianceUseCaseParams params);
  Future<void> cacheAuditFindings(FetchAuditFindingsUseCaseParams params,
      List<AuditFindingEntity> entities);
  Future<List<AuditFindingEntity>> getAuditFindings(
      FetchAuditFindingsUseCaseParams params);
  Future<void> cacheAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params,
      AccidentsSummaryEntity entity);
  Future<AccidentsSummaryEntity> getAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params);
}

class HealthSafetyLocalDataSourceImpl implements HealthSafetyLocalDataSource {
  const HealthSafetyLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheNearMiss(
      FetchNearMissUseCaseParams params, NearMissEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.NEARMISS.${params.organizationId}',
        NearMissModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<NearMissEntity> getNearMiss(FetchNearMissUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.NEARMISS.${params.organizationId}',
        defaultValue: NearMissModel.fromEntity(
            NearMissEntity.empty(params.organizationId)),
      );

      return (result as NearMissModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheAuditCompliance(FetchAuditComplianceUseCaseParams params,
      AuditComplianceSummaryEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.AUDIT.${params.organizationId}',
        AuditComplianceSummaryModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<AuditComplianceSummaryEntity> getAuditCompliance(
      FetchAuditComplianceUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.AUDIT.${params.organizationId}',
        defaultValue: AuditComplianceSummaryModel.fromEntity(
            AuditComplianceSummaryEntity.empty(params.organizationId)),
      );

      return (result as AuditComplianceSummaryModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheAuditFindings(FetchAuditFindingsUseCaseParams params,
      List<AuditFindingEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.AUDIT.FINDINGS.${params.organizationId}',
        entities.map(AuditFindingModel.fromEntity).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<AuditFindingEntity>> getAuditFindings(
      FetchAuditFindingsUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.AUDIT.FINDINGS.${params.organizationId}',
        defaultValue: <AuditFindingEntity>[],
      );

      return List<AuditFindingModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params,
      AccidentsSummaryEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.ACCIDENTS.${params.organizationId}',
        AccidentsSummaryModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<AccidentsSummaryEntity> getAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.ACCIDENTS.${params.organizationId}',
        defaultValue: AccidentsSummaryEntity.empty([]),
      );

      return result is AccidentsSummaryModel ? result.toEntity() : result;
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
