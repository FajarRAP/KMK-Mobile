part of 'accidents_bloc.dart';

abstract class AccidentsState extends Equatable {
  const AccidentsState();  

  @override
  List<Object> get props => [];
}
class AccidentsInitial extends AccidentsState {}
