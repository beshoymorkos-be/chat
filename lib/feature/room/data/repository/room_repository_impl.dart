import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/room/data/data_source/room_data_source.dart';
import 'package:chat/feature/room/data/models/room_model.dart';
import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:chat/feature/room/domain/repository/room_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/app_exception.dart';
@LazySingleton(as:RoomRepository )
class RoomRepositoryImpl implements RoomRepository{
  final RoomDataSource _dataSource;
  RoomRepositoryImpl(this._dataSource);
  @override
  Future<Either<Failure, void>> creatRooms(RoomModel roomModel) async{
    try{
     final result= await _dataSource.creatRooms(roomModel);
      return Right(result);
    }on  AppException catch(e){
      return Left((Failure(e.message)));
    }


  }

  @override
  Future<Either<Failure, List<RoomEntity>>> getRooms()async {
try{
  final results=await _dataSource.getRooms();
  return Right(results.map((re)=>re.toEntity()).toList());
}on AppException catch(e){
  return Left((Failure(e.message)));
}
  }
  
  
}