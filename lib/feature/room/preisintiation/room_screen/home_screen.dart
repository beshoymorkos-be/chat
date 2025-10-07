import 'package:chat/core/resuorces/app_theme.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_state.dart';
import 'package:chat/feature/room/preisintiation/room_cubit/room_cubit.dart';
import 'package:chat/feature/room/preisintiation/room_cubit/room_state.dart';
import 'package:chat/feature/room/preisintiation/room_screen/creat_new_room.dart';
import 'package:chat/feature/room/preisintiation/room_screen/details_my_room.dart';
import 'package:chat/feature/room/preisintiation/room_screen/details_room.dart';
import 'package:chat/feature/room/preisintiation/room_screen/search_room.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  static const routeName='home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    context.read<RoomCubit>().getRoom();
    context.read<AuthCubit>().getUserRoom();
  }
  @override
  Widget build(BuildContext context) {

    return Container(
      decoration:  BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images/background.png')
          )
      ),
      child: isSearching?SearchRoom():
      DefaultTabController(
        length: 2,

          child: Scaffold(
            appBar: AppBar(
              title: Text('Chat App'),
              bottom: TabBar(
                onTap: (index){

                },

              indicatorColor: Colors.white,
                  dividerColor: Colors.transparent,
                  tabs: [
                Text('My rooms',style: Theme.of(context).textTheme.displaySmall,),
                Text('Brose',style: Theme.of(context).textTheme.displaySmall,),
              ]),
              actions: [
                IconButton(onPressed: (){
                  setState(() {
          isSearching = !isSearching;

                  });
                },
                    icon: Icon(isSearching?Icons.close:Icons.search,
                      color:AppTheme.white,size: 30,
                    )
                )
              ],
              leading: IconButton(onPressed: (){
                if(isSearching){


                }
              },
                  icon: Icon(Icons.close)),
            ),
            body: TabBarView(

                children: [
              Padding(
                padding: const EdgeInsets.only(top: 40,left: 20,right: 20),
                child: BlocBuilder<AuthCubit,AuthState>(
                  builder: (context, state) {
                    if (state is LoadingGetUserRoom) {
                      return Center(child: CircularProgressIndicator(),);
                    }
                    else if (state is ErrorGetUserRoom){
                      return Center(child: Text(state.message),);
                    }else if(state is LoadedGetUserRoom) {
                      final room=state.userEntity.rooms;
                     return GridView.builder(
                        itemCount: room.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20),
                        itemBuilder: (context, index) => DetailsMyRoom(
                          userEntity: state.userEntity,
                        roomIndex: index,),);
                    }else {
                      return const Center(child: Text("No Data Found"));
                    }
                  }
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 40,left: 20,right: 20),
                child: BlocBuilder<RoomCubit,RoomState>(
                    builder: (context, state) {
                      if (state is LoadingGetRoom) {
                        return Center(child: CircularProgressIndicator(),);
                      }
                      else if (state is ErrorGetRoom){
                        return Center(child: Text(state.message),);
                      }else if(state is LoadedGetRoom) {
                        final room=state.roomEntity;
                        return GridView.builder(
                          itemCount: room.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 20,
                              crossAxisSpacing: 20),
                          itemBuilder: (context, index) => DetailsRoom(roomEntity: room[index],),);
                      }else {
                        return const Center(child: Text("No Data Found"));
                      }
                    }
                ),
              ),
            ]),
            floatingActionButton:FloatingActionButton(
                onPressed: (){
                  Navigator.of(context).pushNamed(CreatNewRoom.routeName);
                },
                child: Icon(Icons.add,size: 30,color: AppTheme.white,)
            ,) ,
          ),

      ),
    );
  }
}
