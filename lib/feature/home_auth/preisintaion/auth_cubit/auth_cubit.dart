import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/domain/use_cases/login_use_case.dart';
import 'package:chat/feature/home_auth/domain/use_cases/register_use_case.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthCubit extends Cubit<AuthState> {
  final RegisterUseCase _registerUseCase;
  final LoginUseCase _loginUseCase;

  AuthCubit(this._registerUseCase, this._loginUseCase)
      : super(intialRegister());

  Future<void> register(UserModel userModel) async {
    emit(LoadingRegister());

    final result = await _registerUseCase(userModel);

    result.fold(
          (failure) => emit(ErrorRegister(failure.message)),
          (userEntity) => emit(LoadedRegister(userEntity)),
    );
  }

  Future<void> login(UserModel userModel) async {
    emit(LoadingLogin());

    final result = await _loginUseCase(userModel);

    result.fold(
          (failure) => emit(ErrorLogin(failure.message)),
          (userEntity) => emit(LoadedLogin(userEntity)),
    );
  }
}
