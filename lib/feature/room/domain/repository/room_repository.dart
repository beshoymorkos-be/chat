import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/room/data/models/room_model.dart';
import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:dartz/dartz.dart';

abstract class RoomRepository{
  Future<Either<Failure,List<RoomEntity>>>getRooms();
  Future<Either<Failure,void>>creatRooms(RoomModel roomModel);
}