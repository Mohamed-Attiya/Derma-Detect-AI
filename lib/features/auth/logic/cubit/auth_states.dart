import 'package:equatable/equatable.dart';

abstract class AuthStates extends Equatable {
  const AuthStates();
  @override
  List<Object?> get props => [];
}

class InitialAuthState extends AuthStates {}

class ChangePasswordVisibilityState extends AuthStates {}

class LoadingRegisterState extends AuthStates {}
class SuccessRegisterState extends AuthStates {}
class ErrorRegisterState extends AuthStates {
  final String error;
  const ErrorRegisterState({required this.error});
  @override
  List<Object?> get props => [error];
}

class LoadingLoginState extends AuthStates {}
class SuccessLoginState extends AuthStates {}
class ErrorLoginState extends AuthStates {
  final String error;
  const ErrorLoginState({required this.error});
  @override
  List<Object?> get props => [error];
}

class LoadingCreateUserState extends AuthStates {}
class SuccessCreateUserState extends AuthStates {}
class ErrorCreateUserState extends AuthStates {
  final String error;
  const ErrorCreateUserState({required this.error});
  @override
  List<Object?> get props => [error];
}

class LoadingGetUserState extends AuthStates {}
class SuccessGetUserState extends AuthStates {}
class ErrorGetUserState extends AuthStates {
  final String error;
  const ErrorGetUserState({required this.error});
   @override
  List<Object?> get props => [error];
}

class LoadingUpdateUserState extends AuthStates {}
class SuccessUpdateUserState extends AuthStates {}
class ErrorUpdateUserState extends AuthStates {
  final String error;
  const ErrorUpdateUserState({required this.error});
   @override
  List<Object?> get props => [error];
}

class LoadingDeleteUserState extends AuthStates {}
class SuccessDeleteUserState extends AuthStates {}
class ErrorDeleteUserState extends AuthStates {
  final String error;
  const ErrorDeleteUserState({required this.error});
   @override
  List<Object?> get props => [error];
}

class SignOutSuccessState extends AuthStates {}
