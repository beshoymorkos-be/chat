import 'package:chat/feature/room/domain/entity/room_entity.dart';

abstract class RoomState{}
class IntialRoom extends RoomState{}
class LoadingGetRoom extends RoomState{}
class LoadedGetRoom extends RoomState{
final List<RoomEntity> roomEntity;

  LoadedGetRoom(this.roomEntity);

}
class ErrorGetRoom extends RoomState{
  final String message;
  ErrorGetRoom(this.message);
}
class LoadingCreatRoom extends RoomState{}
class LoadedCreatRoom extends RoomState{

}
class ErrorCreatRoom extends RoomState{
  final String message;
  ErrorCreatRoom(this.message);
}