part of 'accidents_bloc.dart';

sealed class AccidentsState extends Equatable {
  const AccidentsState();

  @override
  List<Object> get props => [];
}

final class AccidentsInitial extends AccidentsState {}

final class AccidentsLoading extends AccidentsState {}

final class AccidentsSuccess extends AccidentsState {
  final String orgId;
  final AccidentsDataEntity data;

  const AccidentsSuccess({required this.orgId, required this.data});

  @override
  List<Object> get props => [orgId, data];
}

final class AccidentsFailure extends AccidentsState {
  final String errorMessage;

  const AccidentsFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
