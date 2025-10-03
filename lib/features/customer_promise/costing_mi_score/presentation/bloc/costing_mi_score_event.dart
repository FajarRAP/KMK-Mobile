part of 'costing_mi_score_bloc.dart';

sealed class CostingMiScoreEvent extends Equatable {
  const CostingMiScoreEvent();

  @override
  List<Object> get props => [];
}

final class GetDataMiScore extends CostingMiScoreEvent {
  const GetDataMiScore({
    required this.startDate,
    required this.endDate,
    required this.user,
  });

  GetDataMiScore copyWith({
    String? startDate,
    String? endDate,
    UserEntity? user,
  }) {
    return GetDataMiScore(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      user: user ?? this.user,
    );
  }

  final String startDate;
  final String endDate;
  final UserEntity user;
}
