import 'package:chat/feature/home_auth/domain/entity/user_entity.dart';

import '../../../room/data/models/room_model.dart';

class UserModel{
  String id;
  String? name;
  String email;
  String password;
  List<RoomModel> rooms;

  UserModel({
    required this.id
    , this.name,
    required this.email,
    required this.password,
    this.rooms = const [],
  });
  UserModel.fromJson(Map<String,dynamic>json)
      : this(
    id :json['id'],
    name :json['name'],
    email :json['email'],
    password :json['password'],
    rooms: (json['rooms'] as List<dynamic>? ?? [])
        .map((room) => RoomModel.fromJson(room as Map<String, dynamic>))
        .toList(),
  );
  Map<String,dynamic>toJson()=>{
    'id':id,
    'name':name,
    'email':email,
    'password':password,
    "rooms": rooms.map((room) => room.toJson()).toList(),

  };
  UserEntity toEntity()=>UserEntity(
      id: id,
      email: email,

    rooms: rooms
  );
}