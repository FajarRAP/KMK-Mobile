import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import '../../domain/entities/accidents_details/accidents_detail_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../../domain/usecases/get_accidents_by_organization_use_case.dart';
import '../../domain/usecases/get_accidents_details_use_case.dart';
import '../models/accidents_by_organization/accidents_summary_model.dart';
import '../models/accidents_details/accidents_detail_model.dart';
import '../models/audit_compliance_summary_model.dart';
import '../models/audit_finding_model.dart';
import '../models/near_miss_by_org/near_miss_model.dart';
import '../models/near_miss_details/near_miss_detail_model.dart';

abstract class HealthSafetyRemoteDataSource {
  Future<AuditComplianceSummaryEntity> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params);
  Future<List<AuditFindingEntity>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params);
  Future<NearMissEntity> fetchNearMiss(FetchNearMissUseCaseParams params);
  Future<List<NearMissDetailEntity>> fetchNearMissDetails(
      FetchNearMissDetailsUseCaseParams params);
  Future<AccidentsSummaryEntity> getAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params);
  Future<List<AccidentsDetailEntity>> getAccidentsDetails(
      GetAccidentsDetailsUseCaseParams params);
}

class HealthSafetyRemoteDataSourceImpl implements HealthSafetyRemoteDataSource {
  const HealthSafetyRemoteDataSourceImpl({required this.client});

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
    } on SocketException catch (_) {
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
      const message = 'data compliance not found';
      final exception = handleDioException(de);

      switch (exception) {
        case NotFoundException():
          throw NotFoundException(message: message.toUpperCase());
        case ServerException():
          rethrow;
        case SocketException():
          rethrow;
        default:
          throw InternalException(message: '$exception');
      }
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
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<NearMissDetailEntity>> fetchNearMissDetails(
      FetchNearMissDetailsUseCaseParams params) async {
    try {
      final response = await client.post(
        'hseNearmiss/getDataDetails',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'location': params.location,
        },
      );

      final contents = List.from(response.data['data']);

      return contents
          .map((e) => NearMissDetailModel.fromJson(e).toEntity())
          .toList();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<AccidentsSummaryEntity> getAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params) async {
    try {
      final response = await client.post(
        'hseAccidents/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final contents = List.from(response.data['data']);

      final summary = Map<String, dynamic>.from(contents.first['summary']);

      return AccidentsSummaryModel.fromJson(summary);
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
  Future<List<AccidentsDetailEntity>> getAccidentsDetails(
      GetAccidentsDetailsUseCaseParams params) async {
    try {
      final response = await client.post(
        'hseAccidents/getDataDetails',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'location': params.location,
        },
      );

      final contents = List.from(response.data['data']);

      return contents.map((e) => AccidentsDetailModel.fromJson(e)).toList();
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
