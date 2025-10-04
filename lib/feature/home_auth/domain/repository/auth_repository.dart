import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/domain/entity/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository{
  Future<Either<Failure,UserEntity>>register(UserModel userModel);
  Future<Either<Failure,UserEntity>>login(UserModel userModel);
  Future<Either<Failure,void>>updateUser( UserModel user) ;
  Future<Either<Failure,UserEntity>>getUserRoom() ;

  Future<Either<Failure,void>>logOut();
}