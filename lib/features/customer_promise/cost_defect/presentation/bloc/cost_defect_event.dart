part of 'cost_defect_bloc.dart';

sealed class CostDefectEvent extends Equatable {
  const CostDefectEvent();

  @override
  List<Object> get props => [];
}

final class GetConcpByOrg extends CostDefectEvent {
  const GetConcpByOrg({
    required this.startDate,
    required this.endDate,
  });

  GetConcpByOrg copyWith({
    String? startDate,
    String? endDate,
  }) {
    return GetConcpByOrg(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String startDate;
  final String endDate;
}

final class GetConcpDetails extends CostDefectEvent {
  const GetConcpDetails({
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });

  GetConcpDetails copyWith({
    String? orgId,
    String? startDate,
    String? endDate,
  }) {
    return GetConcpDetails(
      orgId: orgId ?? this.orgId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String orgId;
  final String startDate;
  final String endDate;
}

final class GetConcpHfpaPassRate extends CostDefectEvent {
  const GetConcpHfpaPassRate({
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });

  GetConcpHfpaPassRate copyWith({
    String? orgId,
    String? startDate,
    String? endDate,
  }) {
    return GetConcpHfpaPassRate(
      orgId: orgId ?? this.orgId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String orgId;
  final String startDate;
  final String endDate;
}

final class GetConcpQcDataAccuracy extends CostDefectEvent {
  const GetConcpQcDataAccuracy({
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });

  GetConcpQcDataAccuracy copyWith({
    String? orgId,
    String? startDate,
    String? endDate,
  }) {
    return GetConcpQcDataAccuracy(
      orgId: orgId ?? this.orgId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String orgId;
  final String startDate;
  final String endDate;
}
