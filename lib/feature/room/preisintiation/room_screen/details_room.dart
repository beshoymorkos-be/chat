import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:chat/feature/room/preisintiation/room_screen/join_room.dart';
import 'package:flutter/material.dart';

class DetailsRoom extends StatelessWidget {
  const DetailsRoom({super.key, required this.roomEntity});
final RoomEntity roomEntity;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(JoinRoom.routeName,
        arguments: roomEntity);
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
                'assets/images/${roomEntity.categoryId}.png',
                height: MediaQuery.sizeOf(context).height*0.1,
                //width: 86,
              fit:BoxFit.cover,),
              const SizedBox(height: 10,),
              Flexible(child: Text(roomEntity.name,)),
              const SizedBox(height: 6,),
              Flexible(child: Text(roomEntity.description,style: TextStyle(
                color: Colors.grey
              ),))
            ],
          ),
        ),
      ),
    );
  }
}
