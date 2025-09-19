import 'dart:async';
import 'dart:developer';
import 'dart:ui';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../domain/entities/concp_by_org/concp_by_org_entity.dart';
import '../../domain/use_cases/get_concp_by_org_use_case.dart';
import '../../domain/use_cases/get_concp_detail_use_case.dart';
import '../../domain/use_cases/get_concp_hfpa_pass_rate_use_case.dart';
import '../../domain/use_cases/get_concp_qc_accuracy_use_case.dart';
import '../../domain/use_cases/get_concp_threshold_by_threshold_name_use_case.dart';
import '../../domain/use_cases/get_concp_thresholds_use_case.dart';

part 'cost_defect_event.dart';
part 'cost_defect_state.dart';

class CostDefectBloc extends Bloc<CostDefectEvent, CostDefectState> {
  CostDefectBloc() : super(CostDefectInitial()) {
    on<GetConcpByOrg>(_onGetConcpByOrg);
    on<GetConcpDetails>(_onGetConcpDetails);
    on<GetConcpHfpaPassRate>(_onGetConcpHfpaPassRate);
    on<GetConcpQcDataAccuracy>(_onGetConcpQcDataAccuracy);
  }

  Future<void> _onGetConcpByOrg(
    GetConcpByOrg event,
    Emitter<CostDefectState> emit,
  ) async {
    emit(CostDefectByOrgLoading());

    final results = await Future.wait([
      // K1
      injection<GetConcpByOrgUseCase>().call(GetDataByOrganizationParams(
        orgId: 'K1',
        startDate: event.startDate,
        endDate: event.endDate,
      )),
      injection<GetConcpThresholdsUseCase>().call(ThresholdParams(
        orgId: 'K1',
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'concp',
      )),
      // K6
      injection<GetConcpByOrgUseCase>().call(GetDataByOrganizationParams(
        orgId: 'K6',
        startDate: event.startDate,
        endDate: event.endDate,
      )),
      injection<GetConcpThresholdsUseCase>().call(ThresholdParams(
        orgId: 'K6',
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'concp',
      )),
    ]);

    final k1ConcpByOrgEither =
        results[0] as Either<Failure, List<ConcpByOrgEntity>>;
    final k1ConcpThresholdEither =
        results[1] as Either<Failure, List<ThresholdEntity>>;
    final k6ConcpByOrgEither =
        results[2] as Either<Failure, List<ConcpByOrgEntity>>;
    final k6ConcpThresholdEither =
        results[3] as Either<Failure, List<ThresholdEntity>>;

    k1ConcpByOrgEither.fold(
      (failure) => emit(CostDefectByOrgFailure(message: failure.message)),
      (k1ConcpByOrg) {
        log('k1ConcpByOrg: $k1ConcpByOrg');
        k1ConcpThresholdEither.fold(
          (failure) => emit(CostDefectByOrgFailure(message: failure.message)),
          (k1ConcpThresholds) {
            log('k1ConcpThresholds: $k1ConcpThresholds');
            k6ConcpByOrgEither.fold(
              (failure) =>
                  emit(CostDefectByOrgFailure(message: failure.message)),
              (k6ConcpByOrg) {
                log('k6ConcpByOrg: ${k6ConcpByOrg[0].detail[0].pairs}');
                k6ConcpThresholdEither.fold(
                  (failure) =>
                      emit(CostDefectByOrgFailure(message: failure.message)),
                  (k6ConcpThresholds) {
                    log('k6ConcpThresholds: $k6ConcpThresholds');

                    /// K1
                    // Take each threshold from threshold list
                    final k1ConcpThreshold =
                        _findThreshold(k1ConcpThresholds, 'CoNCP');
                    final k1HfpaPassRateThreshold =
                        _findThreshold(k1ConcpThresholds, 'QC Detection');
                    final k1QcDataAccuracyThreshold =
                        _findThreshold(k1ConcpThresholds, 'QC Accuracy');

                    // Define color for each bucket
                    final k1ConcpColor = _determineColor(
                        k1ConcpByOrg, 'concp', k1ConcpThreshold);
                    log('k1ConcpColor: $k1ConcpColor');

                    final k1HfpaPassRateColor = _determineColor(
                        k1ConcpByOrg, 'hfpapassrate', k1HfpaPassRateThreshold);
                    log('k1HfpaPassRateColor: $k1HfpaPassRateColor');

                    final k1QcDataAccuracyColor = _determineColor(k1ConcpByOrg,
                        'qcdataaccuracy', k1QcDataAccuracyThreshold);
                    log('k1QcDataAccuracyColor: $k1QcDataAccuracyColor');

                    /// K6
                    // Take each threshold from threshold list
                    final k6ConcpThreshold =
                        _findThreshold(k6ConcpThresholds, 'CoNCP');
                    final k6HfpaPassRateThreshold =
                        _findThreshold(k6ConcpThresholds, 'QC Detection');
                    final k6QcDataAccuracyThreshold =
                        _findThreshold(k6ConcpThresholds, 'QC Accuracy');

                    // Define color for each bucket
                    final k6ConcpColor = _determineColor(
                        k6ConcpByOrg, 'concp', k6ConcpThreshold);
                    log('k6ConcpColor: $k6ConcpColor');

                    final k6HfpaPassRateColor = _determineColor(
                        k6ConcpByOrg, 'hfpapassrate', k6HfpaPassRateThreshold);
                    log('k6HfpaPassRateColor: $k6HfpaPassRateColor');

                    final k6QcDataAccuracyColor = _determineColor(k6ConcpByOrg,
                        'qcdataaccuracy', k6QcDataAccuracyThreshold);
                    log('k6QcDataAccuracyColor: $k6QcDataAccuracyThreshold');

                    emit(
                      CostDefectByOrgLoaded(
                        k1ConcpOrg: k1ConcpByOrg,
                        k1ConcpColor: k1ConcpColor,
                        k1HfpaPassRateColor: k1HfpaPassRateColor,
                        k1QcDataAccuracyColor: k1QcDataAccuracyColor,
                        k6ConcpOrg: k6ConcpByOrg,
                        k6ConcpColor: k6ConcpColor,
                        k6HfpaPassRateColor: k6HfpaPassRateColor,
                        k6QcDataAccuracyColor: k6QcDataAccuracyColor,
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> _onGetConcpDetails(
    GetConcpDetails event,
    Emitter<CostDefectState> emit,
  ) async {
    emit(CostDefectDetailsLoading());

    final resultEither = await injection<GetConcpDetailUseCase>().call(
      GetDataByOrganizationParams(
        orgId: event.orgId,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );

    final resultThresholdEither =
        await injection<GetConcpThresholdByThresholdNameUseCase>().call(
      ThresholdParams(
        orgId: event.orgId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'concp',
        thresholdName: 'CoNCP',
      ),
    );

    resultEither.fold(
      (failure) {
        emit(CostDefectDetailsFailure(message: failure.message));
      },
      (concpDetail) {
        final buildings = concpDetail.data.first;

        resultThresholdEither.fold(
          (failure) {
            emit(CostDefectDetailsFailure(message: failure.message));
          },
          (thresholdEntity) {
            emit(CostDefectDetailsLoaded(
              buildings: buildings,
              threshold: thresholdEntity,
            ));
          },
        );
      },
    );
  }

  Future<void> _onGetConcpHfpaPassRate(
    GetConcpHfpaPassRate event,
    Emitter<CostDefectState> emit,
  ) async {
    emit(CostDefectDetailsLoading());

    final resultHfpaEither =
        await injection<GetConcpHfpaPassRateUseCase>().call(
      GetDataByOrganizationParams(
        orgId: event.orgId,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );

    final resultThresholdEither =
        await injection<GetConcpThresholdByThresholdNameUseCase>().call(
      ThresholdParams(
          orgId: event.orgId,
          startDate: event.startDate,
          endDate: event.endDate,
          category: 'concp',
          thresholdName: 'QC Detection'),
    );

    resultHfpaEither.fold(
      (failure) {
        emit(CostDefectDetailsFailure(message: failure.message));
      },
      (concpHfpaPassRate) {
        final buildings = concpHfpaPassRate.data.first;

        resultThresholdEither.fold(
          (failure) {
            emit(CostDefectDetailsFailure(message: failure.message));
          },
          (thresholdEntity) {
            emit(CostDefectDetailsLoaded(
              buildings: buildings,
              threshold: thresholdEntity,
            ));
          },
        );
      },
    );
  }

  Future<void> _onGetConcpQcDataAccuracy(
    GetConcpQcDataAccuracy event,
    Emitter<CostDefectState> emit,
  ) async {
    emit(CostDefectDetailsLoading());

    final resultQcAccuracyEither =
        await injection<GetConcpQcAccuracyUseCase>().call(
      GetDataByOrganizationParams(
        orgId: event.orgId,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );

    final resultThresholdEither =
        await injection<GetConcpThresholdByThresholdNameUseCase>().call(
      ThresholdParams(
        orgId: event.orgId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'concp',
        thresholdName: 'QC Accuracy',
      ),
    );

    resultQcAccuracyEither.fold(
      (failure) {
        emit(CostDefectDetailsFailure(message: failure.message));
      },
      (concpQcDataAccuracy) {
        final buildings = concpQcDataAccuracy.data.first;

        resultThresholdEither.fold(
          (failure) {
            emit(CostDefectDetailsFailure(message: failure.message));
          },
          (thresholdEntity) {
            emit(CostDefectDetailsLoaded(
              buildings: buildings,
              threshold: thresholdEntity,
            ));
          },
        );
      },
    );
  }

  // Helper for determine color for each bucket
  Color _determineColor(
    List<ConcpByOrgEntity> concpOrg,
    String type,
    ThresholdEntity threshold,
  ) {
    final entity = concpOrg.firstWhere(
      (e) {
        return e.type == type;
      },
      orElse: () {
        return ConcpByOrgEntity(
          type: type,
          rate: 'rate',
          actual: 'actual',
          target: 'target',
          copq: 'copq',
          detail: [],
        );
      },
    );
    log('type entity: ${entity.type}');

    return MapColorUtil.mapColor(entity.rate, threshold);
  }

  // Helper for find threshold for each bucket
  ThresholdEntity _findThreshold(
    List<ThresholdEntity> thresholds,
    String name,
  ) {
    return thresholds.firstWhere(
      (e) => e.thresholdName == name,
    );
  }
}
