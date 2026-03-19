import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import 'package:skin_disease_detect/features/auth/domain/entities/user_entity.dart';
import 'package:skin_disease_detect/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:skin_disease_detect/features/auth/domain/usecases/login_usecase.dart';
import 'package:skin_disease_detect/features/auth/domain/usecases/register_usecase.dart';
import 'package:skin_disease_detect/features/auth/domain/usecases/sign_out_usecase.dart';
import 'auth_states.dart';

@injectable
class AuthCubit extends Cubit<AuthStates> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;
  final SignOutUseCase signOutUseCase;

  AuthCubit(
    this.loginUseCase,
    this.registerUseCase,
    this.getCurrentUserUseCase,
    this.signOutUseCase,
  ) : super(InitialAuthState());

  static AuthCubit get(context) => BlocProvider.of(context);

  bool isPassword = true;
  IconData suffix = Icons.visibility_off;
  UserEntity? currentUser;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility_off : Icons.visibility;
    emit(ChangePasswordVisibilityState());
  }

  Future<void> userLogin({required String email, required String password}) async {
    emit(LoadingLoginState());
    final result = await loginUseCase(LoginParams(email: email, password: password));
    result.fold(
      (failure) => emit(ErrorLoginState(error: failure.message)),
      (user) {
        currentUser = user;
        emit(SuccessLoginState());
      },
    );
  }

  Future<void> userRegister({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    emit(LoadingRegisterState());
    final result = await registerUseCase(RegisterParams(
      name: name,
      email: email,
      password: password,
      phone: phone,
    ));
    result.fold(
      (failure) => emit(ErrorRegisterState(error: failure.message)),
      (user) {
        currentUser = user;
        emit(SuccessRegisterState());
      },
    );
  }

  Future<void> getCurrentUser() async {
    emit(LoadingGetUserState());
    final result = await getCurrentUserUseCase(NoParams());
    result.fold(
      (failure) => emit(ErrorGetUserState(error: failure.message)),
      (user) {
        currentUser = user;
        emit(SuccessGetUserState());
      },
    );
  }

  Future<void> signOut() async {
    await signOutUseCase(NoParams());
    currentUser = null;
    emit(SignOutSuccessState());
  }

  // TODO: Add methods for UpdateUser and DeleteUser when implementing Profile feature
}