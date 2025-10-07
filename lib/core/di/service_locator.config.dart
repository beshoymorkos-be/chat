// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:chat/feature/chat/data/repository/message_repository_impl.dart'
    as _i177;
import 'package:chat/feature/chat/domain/repository/message_repository.dart'
    as _i105;
import 'package:chat/feature/chat/domain/use_case/get_message_use_case.dart'
    as _i176;
import 'package:chat/feature/chat/domain/use_case/insert_message_use_case.dart'
    as _i928;
import 'package:chat/feature/chat/presintiation/cubit/chat_cubit.dart' as _i906;
import 'package:chat/feature/home_auth/data/data_source/remote_data/auth_firebase_data.dart'
    as _i871;
import 'package:chat/feature/home_auth/data/repository/auth_repository_impl.dart'
    as _i1036;
import 'package:chat/feature/home_auth/domain/repository/auth_repository.dart'
    as _i613;
import 'package:chat/feature/home_auth/domain/use_cases/get_user_room_use_case.dart'
    as _i167;
import 'package:chat/feature/home_auth/domain/use_cases/login_use_case.dart'
    as _i947;
import 'package:chat/feature/home_auth/domain/use_cases/logout_use_case.dart'
    as _i685;
import 'package:chat/feature/home_auth/domain/use_cases/register_use_case.dart'
    as _i437;
import 'package:chat/feature/home_auth/domain/use_cases/update_user_use_case.dart'
    as _i709;
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart'
    as _i55;
import 'package:chat/feature/room/data/data_source/room_data_source.dart'
    as _i588;
import 'package:chat/feature/room/data/repository/room_repository_impl.dart'
    as _i70;
import 'package:chat/feature/room/domain/repository/room_repository.dart'
    as _i318;
import 'package:chat/feature/room/domain/use_cases/creat_room_use_cases.dart'
    as _i224;
import 'package:chat/feature/room/domain/use_cases/get_room_use_case.dart'
    as _i854;
import 'package:chat/feature/room/preisintiation/room_cubit/room_cubit.dart'
    as _i818;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i871.AuthFirebaseData>(() => _i871.AuthFirebaseData());
    gh.lazySingleton<_i588.RoomDataSource>(() => _i588.RoomDataSource());
    gh.lazySingleton<_i105.MessageRepository>(
        () => _i177.MessageRepositoryImpl(gh<_i588.RoomDataSource>()));
    gh.lazySingleton<_i318.RoomRepository>(
        () => _i70.RoomRepositoryImpl(gh<_i588.RoomDataSource>()));
    gh.lazySingleton<_i224.CreatRoomUseCases>(
        () => _i224.CreatRoomUseCases(gh<_i318.RoomRepository>()));
    gh.lazySingleton<_i854.GetRoomUseCase>(
        () => _i854.GetRoomUseCase(gh<_i318.RoomRepository>()));
    gh.singleton<_i818.RoomCubit>(() => _i818.RoomCubit(
          gh<_i224.CreatRoomUseCases>(),
          gh<_i854.GetRoomUseCase>(),
        ));
    gh.singleton<_i613.AuthRepository>(
        () => _i1036.AuthRepositoryImpl(gh<_i871.AuthFirebaseData>()));
    gh.lazySingleton<_i176.GetMessageUseCase>(
        () => _i176.GetMessageUseCase(gh<_i105.MessageRepository>()));
    gh.lazySingleton<_i928.InsertMessageUseCase>(
        () => _i928.InsertMessageUseCase(gh<_i105.MessageRepository>()));
    gh.singleton<_i947.LoginUseCase>(
        () => _i947.LoginUseCase(gh<_i613.AuthRepository>()));
    gh.singleton<_i685.LogoutUseCase>(
        () => _i685.LogoutUseCase(gh<_i613.AuthRepository>()));
    gh.singleton<_i437.RegisterUseCase>(
        () => _i437.RegisterUseCase(gh<_i613.AuthRepository>()));
    gh.lazySingleton<_i167.GetUserRoomUseCase>(
        () => _i167.GetUserRoomUseCase(gh<_i613.AuthRepository>()));
    gh.lazySingleton<_i709.UpdateUserUseCase>(
        () => _i709.UpdateUserUseCase(gh<_i613.AuthRepository>()));
    gh.singleton<_i55.AuthCubit>(() => _i55.AuthCubit(
          gh<_i437.RegisterUseCase>(),
          gh<_i947.LoginUseCase>(),
          gh<_i167.GetUserRoomUseCase>(),
          gh<_i709.UpdateUserUseCase>(),
        ));
    gh.singleton<_i906.ChatCubit>(() => _i906.ChatCubit(
          gh<_i176.GetMessageUseCase>(),
          gh<_i928.InsertMessageUseCase>(),
        ));
    return this;
  }
}
