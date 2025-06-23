import 'package:equatable/equatable.dart';

sealed class LoginButtonState extends Equatable {
  @override
  List<Object?> get props => [];
}

class InitialState extends LoginButtonState {}

class LoginValidationSuccess extends LoginButtonState {}

class LoginValidationError extends LoginButtonState {}

class ButtonEnabled extends LoginButtonState {}

class ButtonDisabled extends LoginButtonState {}
