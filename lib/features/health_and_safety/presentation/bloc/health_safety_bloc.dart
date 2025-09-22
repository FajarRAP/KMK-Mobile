import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';

part 'health_safety_event.dart';
part 'health_safety_state.dart';

class HealthSafetyBloc extends Bloc<HealthSafetyEvent, HealthSafetyState> {
  HealthSafetyBloc({
    required FetchAuditComplianceUseCase fetchAuditComplianceUseCase,
    required FetchAuditFindingsUseCase fetchAuditFindingsUseCase,
    required FetchNearMissUseCase fetchNearMissUseCase,
  })  : _fetchAuditComplianceUseCase = fetchAuditComplianceUseCase,
        _fetchAuditFindingsUseCase = fetchAuditFindingsUseCase,
        _fetchNearMissUseCase = fetchNearMissUseCase,
        super(HealthSafetyInitial()) {
    on<FetchAuditComplianceEvent>(_fetchAuditComplianceSummary);
    on<FetchAuditFindingsEvent>(_fetchAuditFindings);
    on<FetchNearMissEvent>(_fetchNearMiss);
    on<TokenExpiredEvent>(_tokenExpired);
  }

  final FetchAuditComplianceUseCase _fetchAuditComplianceUseCase;
  final FetchAuditFindingsUseCase _fetchAuditFindingsUseCase;
  final FetchNearMissUseCase _fetchNearMissUseCase;

  final _nearMisses = <NearMissEntity>[];
  final _auditComplianceSummaries = <AuditComplianceSummaryEntity>[];
  var startDate = DateTime.now();
  var endDate = DateTime.now();

  FutureOr<void> _fetchNearMiss(
      FetchNearMissEvent event, Emitter<HealthSafetyState> emit) async {
    emit(FetchNearMissLoading());

    final params = FetchNearMissUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final result = await _fetchNearMissUseCase(params);

    result.fold(
      (failure) => emit(FetchNearMissError(failure)),
      (nearMiss) {
        if (_nearMisses.length == 1) {
          // After got either K1 or K6, fetch the other one
          emit(FetchNearMissLoaded(List.from(_nearMisses..add(nearMiss))));
        } else {
          // Fetch first organization, either K1 or K6
          _nearMisses
            ..clear()
            ..add(nearMiss);
        }
      },
    );
  }

  FutureOr<void> _fetchAuditComplianceSummary(
      FetchAuditComplianceEvent event, Emitter<HealthSafetyState> emit) async {
    emit(FetchAuditComplianceLoading());

    final params = FetchAuditComplianceUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final result = await _fetchAuditComplianceUseCase(params);

    result.fold(
      (failure) => emit(FetchAuditComplianceError(failure)),
      (auditComplianceSummary) {
        if (_auditComplianceSummaries.length == 1) {
          // After got either K1 or K6, fetch the other one
          emit(FetchAuditComplianceLoaded(List.from(
              _auditComplianceSummaries..add(auditComplianceSummary))));
        } else {
          // Fetch first organization, either K1 or K6
          _auditComplianceSummaries
            ..clear()
            ..add(auditComplianceSummary);
        }
      },
    );
  }

  FutureOr<void> _fetchAuditFindings(
      FetchAuditFindingsEvent event, Emitter<HealthSafetyState> emit) async {
    emit(FetchAuditFindingsLoading());

    final params = FetchAuditFindingsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final result = await _fetchAuditFindingsUseCase(params);

    result.fold(
      (failure) => emit(FetchAuditFindingsError(failure)),
      (auditFindings) => emit(FetchAuditFindingsLoaded(auditFindings)),
    );
  }

  FutureOr<void> _tokenExpired(
          TokenExpiredEvent event, Emitter<HealthSafetyState> emit) async =>
      emit(TokenExpiredHealthSafetyState());
}
