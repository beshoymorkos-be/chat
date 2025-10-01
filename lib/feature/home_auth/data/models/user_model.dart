import 'package:chat/feature/home_auth/domain/entity/user_entity.dart';

class UserModel{
  String id;
  String? name;
  String email;
  String password;

  UserModel({
    required this.id
    , this.name,
    required this.email,
    required this.password
  });
  UserModel.fromJson(Map<String,dynamic>json)
      : this(
    id :json['id'],
    name :json['name'],
    email :json['email'],
    password :json['password'],
  );
  Map<String,dynamic>toJson()=>{
    'id':id,
    'name':name,
    'email':email,
    'password':password,

  };
  UserEntity toEntity()=>UserEntity(
      id: id,
      email: email,
      password: password
  );
}