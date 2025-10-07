import 'package:chat/feature/chat/presintiation/chat_screen/chat_screen.dart';
import 'package:chat/feature/home_auth/domain/entity/user_entity.dart';
import 'package:flutter/material.dart';

class DetailsMyRoom extends StatelessWidget {
  const DetailsMyRoom({super.key, required this.userEntity,
    required this.roomIndex});
  final UserEntity userEntity;
  final int roomIndex;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(ChatScreen.routeName,
        arguments: userEntity.rooms[roomIndex].id
        );
      },
      child: Material(

        elevation: 15,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration:
          BoxDecoration(
              color: Colors.white
          ),
          child: Column(
            children: [
              Image.asset(
                'assets/images/${userEntity.rooms[roomIndex].categoryId}.png',
                height: MediaQuery.sizeOf(context).height*0.1,
                //width: 86,
                fit:BoxFit.cover,),
              const SizedBox(height: 10,),
              Flexible(child: Text(userEntity.rooms[roomIndex].name,)),
              const SizedBox(height: 6,),
              Flexible(child: Text(userEntity.rooms[roomIndex].description,style: TextStyle(
                  color: Colors.grey
              ),))
            ],
          ),
        ),
      ),
    );
  }
}
