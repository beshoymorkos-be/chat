import '../../../room/data/models/room_model.dart';

class UserEntity{
  String id;
  String? name;
  String email;

  List<RoomModel> rooms;

  UserEntity({
    required this.id
    , this.name,
    required this.email,

    this.rooms = const [],
  });
}