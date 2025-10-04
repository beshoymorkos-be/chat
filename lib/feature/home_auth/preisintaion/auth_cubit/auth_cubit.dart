import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/domain/use_cases/get_user_room_use_case.dart';
import 'package:chat/feature/home_auth/domain/use_cases/login_use_case.dart';
import 'package:chat/feature/home_auth/domain/use_cases/register_use_case.dart';
import 'package:chat/feature/home_auth/domain/use_cases/update_user_use_case.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthCubit extends Cubit<AuthState> {
  final RegisterUseCase _registerUseCase;
  final LoginUseCase _loginUseCase;
  final UpdateUserUseCase _updateUserUseCase;
final GetUserRoomUseCase _getUserRoomUseCase;
  UserModel? currentUser;

  AuthCubit(this._registerUseCase, this._loginUseCase,
      this._getUserRoomUseCase,
      this._updateUserUseCase)
      : super(intialRegister());

  Future<void> register(UserModel userModel) async {
    emit(LoadingRegister());

    final result = await _registerUseCase(userModel);

    result.fold(
          (failure) => emit(ErrorRegister(failure.message)),
          (userEntity) {
        currentUser = UserModel(
          id: userEntity.id,
          name: userModel.name,
          email: userEntity.email,
          password: '',
          rooms: [],
        );

        emit(LoadedRegister(userEntity));
      },
    );
  }

  Future<void> login(UserModel userModel) async {
    emit(LoadingLogin());

    final result = await _loginUseCase(userModel);

    result.fold(
          (failure) => emit(ErrorLogin(failure.message)),
          (userEntity) {
        currentUser = UserModel(
          id: userEntity.id,
          name: userEntity.name ?? "",
          email: userEntity.email,
          password: '',
          rooms: userEntity.rooms ?? [],
        );

        emit(LoadedLogin(userEntity));
      },
    );
  }

  Future<void> updateUser(UserModel user) async {
    emit(LoadingUpdate());

    final result = await _updateUserUseCase(user);

    result.fold(
          (failure) => emit(ErrorUpdate(failure.message)),
          (_) {
        currentUser = user;
        getUserRoom();
      },
    );
  }
  Future<void>getUserRoom()async{
    emit(LoadingGetUserRoom());
    final result=await _getUserRoomUseCase();
    result.fold( (failure) => emit(ErrorGetUserRoom(failure.message)),

            (userEntity)=>emit(LoadedGetUserRoom(userEntity)));
  }
}
