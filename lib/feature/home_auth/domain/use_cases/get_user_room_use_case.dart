import 'package:chat/feature/home_auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entity/user_entity.dart';
@lazySingleton
class GetUserRoomUseCase{
  final AuthRepository _repository;
  GetUserRoomUseCase(this._repository);
  Future<Either<Failure, UserEntity>>call() =>_repository.getUserRoom();
}