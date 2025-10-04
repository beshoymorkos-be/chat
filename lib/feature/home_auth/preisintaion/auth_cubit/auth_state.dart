import 'package:chat/feature/home_auth/domain/entity/user_entity.dart';

abstract class AuthState{}
class intialRegister extends AuthState{}
class LoadingRegister extends AuthState{}
class LoadedRegister extends AuthState{
  final UserEntity userEntity;
  LoadedRegister(this.userEntity);
}
class ErrorRegister extends AuthState{
  final String message;
  ErrorRegister(this.message);
}
class LoadingLogin extends AuthState{}
class LoadedLogin extends AuthState{
  final UserEntity userEntity;
  LoadedLogin(this.userEntity);
}
class ErrorLogin extends AuthState{
  final String message;
  ErrorLogin(this.message);
}
class LoadingUpdate extends AuthState{}
class LoadedUpdate extends AuthState{}
class ErrorUpdate extends AuthState{
  final String message;
  ErrorUpdate(this.message);
}
class LoadingGetUserRoom extends AuthState{}
class LoadedGetUserRoom extends AuthState{
  final UserEntity userEntity;
  LoadedGetUserRoom(this.userEntity);
}
class ErrorGetUserRoom extends AuthState {
  final String message;

  ErrorGetUserRoom(this.message);
}