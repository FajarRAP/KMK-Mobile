import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../models/audit_compliance_summary_model.dart';
import '../models/audit_finding_model.dart';
import '../models/near_miss_model.dart';

abstract class HealthSafetyRemoteDataSources {
  Future<AuditComplianceSummaryEntity> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params);
  Future<List<AuditFindingEntity>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params);
  Future<NearMissEntity> fetchNearMiss(FetchNearMissUseCaseParams params);
}

class HealthSafetyRemoteDataSourcesImpl
    implements HealthSafetyRemoteDataSources {
  const HealthSafetyRemoteDataSourcesImpl({required this.client});

  final Dio client;

  @override
  Future<AuditComplianceSummaryEntity> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params) async {
    try {
      final response = await client.post(
        'compliance/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final contents = List.from(response.data['data']);

      return AuditComplianceSummaryModel.fromJson(
        params.organizationId,
        contents.first,
      ).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<AuditFindingEntity>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params) async {
    try {
      final response = await client.post(
        'compliance/getMajorFindingDetails',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final contents = List.from(response.data['data']);

      return contents
          .map((e) => AuditFindingModel.fromJson(e).toEntity())
          .toList();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<NearMissEntity> fetchNearMiss(
      FetchNearMissUseCaseParams params) async {
    try {
      final response = await client.post(
        'hseNearmiss/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final contents = List.from(response.data['data']);

      return NearMissModel.fromJson(contents.first['summary']).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
