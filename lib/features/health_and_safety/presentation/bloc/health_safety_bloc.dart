import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/near_miss_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';

part 'health_safety_event.dart';
part 'health_safety_state.dart';

class HealthSafetyBloc extends Bloc<HealthSafetyEvent, HealthSafetyState> {
  HealthSafetyBloc({
    required FetchAuditComplianceUseCase fetchAuditComplianceUseCase,
    required FetchNearMissUseCase fetchNearMissUseCase,
  })  : _fetchAuditComplianceUseCase = fetchAuditComplianceUseCase,
        _fetchNearMissUseCase = fetchNearMissUseCase,
        super(HealthSafetyInitial()) {
    on<FetchNearMissEvent>(_fetchNearMiss);
    on<FetchAuditComplianceEvent>(_fetchAuditComplianceSummary);
    on<TokenExpiredEvent>(_tokenExpired);
  }

  final FetchNearMissUseCase _fetchNearMissUseCase;
  final FetchAuditComplianceUseCase _fetchAuditComplianceUseCase;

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

  FutureOr<void> _tokenExpired(
          TokenExpiredEvent event, Emitter<HealthSafetyState> emit) async =>
      emit(TokenExpiredHealthSafetyState());
}
