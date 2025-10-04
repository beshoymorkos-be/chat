import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/room/data/models/room_model.dart';
import 'package:chat/feature/room/domain/repository/room_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class CreatRoomUseCases{
  final RoomRepository _repository;
  CreatRoomUseCases(this._repository);

 Future<Either<Failure,void>> call(RoomModel roomModel)=>_repository.creatRooms(roomModel);
}