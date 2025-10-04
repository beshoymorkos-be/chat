import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart';
import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/room_model.dart';

class JoinRoom extends StatelessWidget {
  static const routeName='join';
  const JoinRoom({super.key});

  @override
  Widget build(BuildContext context) {
    final room = ModalRoute.of(context)!.settings.arguments as RoomEntity;
    return Container(
          decoration:  BoxDecoration(
              color: Colors.white,
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/background.png')
              )
          ),
      child: Scaffold(
        appBar: AppBar(title: Text('join room'),),
        body: ElevatedButton(onPressed: (){
          final authCubit = context.read<AuthCubit>();
          final currentUser = authCubit.currentUser!;
          final updatedRooms = List<RoomModel>.from(currentUser.rooms)..add(RoomModel(
            id: room.id,
              name: room.name,
              description: room.description,
              categoryId: room.categoryId)
          );

          print("USER ID: ${currentUser.id}");

          authCubit.updateUser(UserModel(

              id:currentUser.id ,
              email: currentUser.email,
              password: currentUser.password,
          rooms: updatedRooms
          ));

        }, child: Text('join')),
      ),
    );
  }
}
