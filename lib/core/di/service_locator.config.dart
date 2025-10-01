// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:chat/feature/home_auth/data/data_source/remote_data/auth_firebase_data.dart'
    as _i871;
import 'package:chat/feature/home_auth/data/repository/auth_repository_impl.dart'
    as _i1036;
import 'package:chat/feature/home_auth/domain/repository/auth_repository.dart'
    as _i613;
import 'package:chat/feature/home_auth/domain/use_cases/login_use_case.dart'
    as _i947;
import 'package:chat/feature/home_auth/domain/use_cases/logout_use_case.dart'
    as _i685;
import 'package:chat/feature/home_auth/domain/use_cases/register_use_case.dart'
    as _i437;
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart'
    as _i55;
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
    gh.singleton<_i613.AuthRepository>(
        () => _i1036.AuthRepositoryImpl(gh<_i871.AuthFirebaseData>()));
    gh.singleton<_i947.LoginUseCase>(
        () => _i947.LoginUseCase(gh<_i613.AuthRepository>()));
    gh.singleton<_i685.LogoutUseCase>(
        () => _i685.LogoutUseCase(gh<_i613.AuthRepository>()));
    gh.singleton<_i437.RegisterUseCase>(
        () => _i437.RegisterUseCase(gh<_i613.AuthRepository>()));
    gh.singleton<_i55.AuthCubit>(() => _i55.AuthCubit(
          gh<_i437.RegisterUseCase>(),
          gh<_i947.LoginUseCase>(),
        ));
    return this;
  }
}
