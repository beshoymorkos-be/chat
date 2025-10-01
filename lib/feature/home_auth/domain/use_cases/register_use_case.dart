import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failure.dart';
import '../entity/user_entity.dart';
@singleton
class RegisterUseCase{
  final AuthRepository _repository;
  RegisterUseCase(this._repository);

 Future<Either<Failure, UserEntity>>call(UserModel userModel)=>_repository.register(userModel);
}