import 'package:chat/feature/chat/presintiation/chat_screen/chat_screen.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart';
import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/resuorces/app_theme.dart';
import '../../../room/data/models/room_model.dart';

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
        body: Container(
          height: MediaQuery.sizeOf(context).height*0.7,
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.only(left: 20,right: 20,top: 40,),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              boxShadow:[
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(2, 3),

                )
              ]
          ),
          width: double.infinity,
          child: Column(
            children: [
              Text('Hello, Welcome to our chat room',style:
                TextStyle(fontSize: 14,color: Colors.black54),),
              Text('Join The ${room.name}!',style:
              TextStyle(fontSize: 20,color: Colors.black,
                  fontWeight: FontWeight.bold),),
              const SizedBox(height: 20,),
              Image.asset('assets/images/${room.categoryId}.png',height: 200,
              width: 200,),
              const SizedBox(height: 20,),
              Flexible(
                child: Text('${room.description}',
                    style: TextStyle(fontSize: 14,color: Colors.black54),),
              ),
              const SizedBox(height: 20,),
              ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(AppTheme.primary),
                    foregroundColor:  MaterialStateProperty.all(AppTheme.white),
                  ),
                  onPressed: () {
                    final authCubit = context.read<AuthCubit>();
                    final currentUser = authCubit.currentUser!;
                    final isAlerady = currentUser.rooms.any((e) =>
                    e.id == room.id);
                    if (isAlerady) {
                      Navigator.of(context).pushNamed(ChatScreen.routeName,
                      arguments: room.id);
                    } else {
                      final updatedRooms = List<RoomModel>.from(
                          currentUser.rooms)
                        ..add(RoomModel(
                            id: room.id,
                            name: room.name,
                            description: room.description,
                            categoryId: room.categoryId)
                        );

                      print("USER ID: ${currentUser.id}");

                      authCubit.updateUser(UserModel(

                          id: currentUser.id,
                          email: currentUser.email,
                          password: currentUser.password,
                          rooms: updatedRooms
                      ));
                      Navigator.of(context).pushNamed(ChatScreen.routeName,
                          arguments: room.id);
                    }

                  },child: Align(
                alignment: Alignment.bottomCenter,
                child: Text('join',style: TextStyle(
                    fontSize: 20)
                ),
              )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
