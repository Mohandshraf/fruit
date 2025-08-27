part of 'signup_cubit.dart';

@immutable
class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final UserEntity userEntity;

  SignupSuccess({required this.userEntity});
  
}

class SignupFailure extends SignupState {
  final String erroMassage;

  SignupFailure({required this.erroMassage});
}
