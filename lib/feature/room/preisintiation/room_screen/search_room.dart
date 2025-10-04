import 'package:chat/feature/room/domain/entity/room_entity.dart';
import 'package:chat/feature/room/preisintiation/room_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/resuorces/app_theme.dart';
import '../room_cubit/room_cubit.dart';
import '../room_cubit/room_state.dart';
import 'details_room.dart';

class SearchRoom extends StatefulWidget {
  const SearchRoom({super.key});
  static const routeName='search';

  @override
  State<SearchRoom> createState() => _SearchRoomState();
}

class _SearchRoomState extends State<SearchRoom> {
  List<RoomEntity>room=[];
  List<RoomEntity>filtreRoom=[];
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RoomCubit,RoomState>(
        builder: (context, state) {
          if (state is LoadingGetRoom) {
            return Center(child: CircularProgressIndicator(),);
          }
          else if (state is ErrorGetRoom){
            return Center(child: Text(state.message),);
          }else if(state is LoadedGetRoom) {
             room=state.roomEntity;
            filtreRoom=filtreRoom.isEmpty && searchController.text.isEmpty
          ?room :filtreRoom;
            return Scaffold(
              appBar: AppBar(
                leading: IconButton(onPressed: (){
                  Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
                },
                    icon: Icon(Icons.close)),
                title: TextFormField(
                    controller: searchController,
                    onChanged: (input) {
                      _search(input);
                    },
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(
                          fontSize: 18
                      ),
                      filled:true ,
                      fillColor: AppTheme.white,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)
                      ),
                    ),
              ),
              ),
        body: Padding(
          padding: const EdgeInsets.only(top: 40,left: 20,right: 20),
          child: GridView.builder(
                    itemCount: filtreRoom.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 20),
                    itemBuilder: (context, index) => DetailsRoom(roomEntity: filtreRoom[index],),),
        ),
    );
            }else {
              return const Center(child: Text("No Data Found"));
            }
          }

    );
  }
  void _search(String input){
    setState(() {
      filtreRoom=room.where((e)=>
          e.name.toLowerCase().startsWith(
              input.toLowerCase())).toList();

    });
  }
}
