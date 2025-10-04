import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:chat/feature/room/domain/repository/room_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class GetRoomUseCase{
  final RoomRepository _repository;
  GetRoomUseCase(this._repository);
 Future<Either<Failure,List<RoomEntity>>> call()=>_repository.getRooms();
}