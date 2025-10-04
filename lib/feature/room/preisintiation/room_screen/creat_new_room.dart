
import 'package:chat/core/utils/ui_utils.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart';
import 'package:chat/feature/room/data/models/room_model.dart';
import 'package:chat/feature/room/preisintiation/room_cubit/room_cubit.dart';
import 'package:chat/feature/room/preisintiation/room_cubit/room_state.dart';
import 'package:chat/feature/room/preisintiation/room_screen/home_screen.dart';
import 'package:chat/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/resuorces/app_theme.dart';
import '../../data/models/category_model.dart';
class CreatNewRoom extends StatefulWidget {
static const routeName='creat';
  const CreatNewRoom({super.key});

  @override
  State<CreatNewRoom> createState() => _CreatNewRoomState();
}

class _CreatNewRoomState extends State<CreatNewRoom> {
 final TextEditingController _roomName=TextEditingController();
  final TextEditingController _roomDis=TextEditingController();
 final _formKey = GlobalKey<FormState>();
String?_selectedClass;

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
      child: Form(
        key: _formKey,

        child: Scaffold(
          appBar: AppBar(
            title: Text('Chat App'),
          ),
         body:
            Container(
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text('Creat New Room',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                 const SizedBox(height: 30,),
                  Image.asset('assets/images/room.png'),
                  const SizedBox(height: 30,),
                  TextFormField(
                    validator: (value){
                      if(value ==null||value.isEmpty){
                        return' Enter the room';
                      }
                    },
                    autovalidateMode: AutovalidateMode.onUserInteraction,

                    controller: _roomName,
                    decoration:InputDecoration(
                      hintText: 'Enter  Room Name',
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 16
                      )
                    ) ,
                  ),
                  const SizedBox(height: 30,),
                  DropdownButtonFormField(
                    value: _selectedClass,
                    decoration: const InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      labelText: "Category",
                      labelStyle:
                      TextStyle(fontSize: 16, color: Colors.grey)
                      ,
                      border: OutlineInputBorder(
                          borderSide: BorderSide(
                        color: Colors.black
                      )
                      ),
                    ),
                    items: CategoryModel.category.map((cls) {
                      return DropdownMenuItem(
                        value: cls.id,
                        child: Align(
                         alignment: Alignment.centerLeft,
                          child: Text(cls.name,style: TextStyle(color: Colors.black),),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedClass = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return "Enter the Category";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30,),

                  TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value){
                      if(value==null||value.length<5){
                        return 'Descreption is must more than 5';
                      }
                    },

                    controller: _roomDis,
                    decoration:InputDecoration(
                        hintText: 'Enter  Room Descreption',
                        hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 16
                        )
                    ) ,
                  ),
                  SizedBox(height: 60,),
                 Container(
                   width: 256,

                   child: BlocListener<RoomCubit,RoomState>(
                     listener: (context, state) {
                       if(state is LoadingCreatRoom){
                         UiUtils.showLoading(context);
                       }else if (state is ErrorCreatRoom){
                         UiUtils.hideLoading(context);
                         UiUtils.showMessage(state.message);
                       }
                       else if(state is LoadedCreatRoom){
                         UiUtils.hideLoading(context);
                         Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);

                       }
                     },
                     child: ElevatedButton(
                       style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(AppTheme.primary),
                         foregroundColor:  MaterialStateProperty.all(AppTheme.white),
                       ),
                         onPressed: (){
                         if(_formKey.currentState?.validate()==true){
                           context.read<RoomCubit>().creatRooms(RoomModel(
                               name: _roomName.text,
                               description: _roomDis.text,
                               categoryId: _selectedClass!));
                         }
                         },

                         child:Text('Creat',style: TextStyle(
                           fontSize: 20
                         ),
                         )
                     ),
                   ),
                 )

                ],
              ),
            ),
            ),
         ),
      )

    );
  }
}
