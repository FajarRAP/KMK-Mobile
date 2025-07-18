part of 'ftt_bloc.dart';

abstract class FttState extends Equatable {
  const FttState();  

  @override
  List<Object> get props => [];
}
class FttInitial extends FttState {}
