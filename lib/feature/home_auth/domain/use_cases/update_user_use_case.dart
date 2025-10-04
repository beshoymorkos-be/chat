import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
@lazySingleton
class UpdateUserUseCase{
  final AuthRepository _repository;
  UpdateUserUseCase(this._repository);
  Future<Either<Failure, void>>call(UserModel user)=>_repository.updateUser(user);
}