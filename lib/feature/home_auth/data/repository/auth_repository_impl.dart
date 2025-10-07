import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/home_auth/data/data_source/remote_data/auth_firebase_data.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/domain/entity/user_entity.dart';
import 'package:chat/feature/home_auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/app_exception.dart';
@Singleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository{
  final AuthFirebaseData _authFirebaseData;

  AuthRepositoryImpl(this._authFirebaseData);
  @override
  Future<Either<Failure, void>> logOut() async{
   final result= await _authFirebaseData.logOut();
    return Right(result);
  }

  @override
  Future<Either<Failure, UserEntity>> login(UserModel userModel) async{
    try {
      final result = await _authFirebaseData.login(userModel);
      return Right(result.toEntity());
    }on AppException catch(e){
return Left((Failure(e.message)));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register(UserModel userModel) async{
  try{
  final uid=await _authFirebaseData.register(userModel);
   final userEntity=UserEntity(id: uid,
      name: userModel.name,
      rooms: userModel.rooms,
      email: userModel.email,
      );
   print('bbbbb $userEntity');
  return Right(userEntity);
  }on AppException catch(e){
    return Left((Failure(e.message)));
  }
  }

  @override
  Future<Either<Failure, void>> updateUser(UserModel user) async{
    try {
     final updateUser= await _authFirebaseData.updateUser(user);
     return Right(updateUser);
    }on AppException catch(e){
      return Left((Failure(e.message)));
    }

  }

  @override
  Future<Either<Failure, UserEntity>> getUserRoom() async{
    try{
      final userId=FirebaseAuth.instance.currentUser!.uid;
      final result=await _authFirebaseData.getRooms(userId);
      return Right(result.toEntity());
    }on AppException catch(e){
      return Left((Failure(e.message)));
    }
  }

}