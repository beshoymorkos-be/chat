import 'package:chat/feature/chat/data/models/message_model.dart';
import 'package:chat/feature/chat/domain/entity/message_entity.dart';
import 'package:chat/feature/chat/presintiation/chat_screen/recieved_message.dart';
import 'package:chat/feature/chat/presintiation/chat_screen/sent_message.dart';
import 'package:chat/feature/chat/presintiation/cubit/chat_cubit.dart';
import 'package:chat/feature/chat/presintiation/cubit/chat_state.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/resuorces/app_theme.dart';

class ChatScreen extends StatefulWidget {
  static const routeName='sent';
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller=TextEditingController();
  final ScrollController _scrollController=ScrollController();
  late final String roomId;
  late final UserModel currentUser;
   List<MessageEntity> messages=[];
  @override
  void initState() {
    super.initState();
    // بتنادي الحاجه بعد ما يتعمل build
    WidgetsBinding.instance.addPostFrameCallback((_) {
       roomId=ModalRoute.of(context)!.settings.arguments as String;
      context.read<ChatCubit>().getMessage(roomId);
      currentUser=context.read<AuthCubit>().currentUser!;

    },);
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
      child: Scaffold(
appBar: AppBar(
  title: Text('Chat App'),

),
        body: Container(
            height: MediaQuery.sizeOf(context).height*0.8,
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
              Expanded(
                  child: BlocBuilder<ChatCubit,ChatState>(
                    buildWhen: (previous, current) =>
                      previous is GettMessageLoading || current is GettMessageLoading
                    ,
          builder: (context, state) {
            if (state is GettMessageLoading) {
              return Center(child: CircularProgressIndicator(),);
            }
            else if (state is GettMessageError){
              return Center(child: Text(state.message),);
            }else if(state is GettMessageLoaded) {
              return StreamBuilder(
                stream: state.stream,
                  builder:(context, snapshot) {
               if(snapshot.hasData){
                 messages=snapshot.data!;
                 WidgetsBinding.instance.addPostFrameCallback((_) {
                   if (_scrollController.hasClients) {
                     _scrollController.animateTo(
                       _scrollController.position.maxScrollExtent,
                       duration: const Duration(milliseconds: 200),
                       curve: Curves.easeOut,
                     );
                   }
                 });
               }
                   return ListView.builder(
controller: _scrollController,
                      itemCount: messages.length,

                      itemBuilder: (context, index) {
                        final message=messages[index];
                     final  isMyMessage= context.read<ChatCubit>().isMyMessage(message.sanderdId,
                     currentUser.id
                     );
                        if(isMyMessage){
                          return SentMessage(message: message,);
                        }else{
                        return  RecievedMessage(message: message,);
                        }
                      });
                  },

              );
            }else{
              return Text('no message');
            }
            }
              )
              ),
              SizedBox(height: 10,),

              Row(
                children: [
                  Expanded(child: TextField(
                    controller: _controller,

                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
              color:Colors.grey,
              ),
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(12)
            )
        ),
                    hintText: 'type a message',
                    hintStyle: TextStyle(color: Colors.black54),
                    enabledBorder:OutlineInputBorder(
                      borderSide: BorderSide(
                        color:Colors.grey,
                      ),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12)
                      )
                    ),
                    contentPadding: EdgeInsets.only(left: 8)

                  ),

                  )
                  ),
                  const  SizedBox(width: 8,),

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(onPressed: () {
                      if(_controller.text.isEmpty)return;
                      context.read<ChatCubit>().sendMessage(
                        MessageModel(content: _controller.text,
                            sanderdId: currentUser.id,
                            sanderdName:currentUser.name ?? "No Name",
                            roomId: roomId,
                            dateTime: DateTime.now())
                      );
                      _controller.clear();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: AppTheme.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                        child:Row(
                          children: [
                            Text('send'),
                          const  SizedBox(width: 8,),
                            Icon(Icons.send)
                          ],
                        ) ),
                  )
                ],
              )
            ],
          ),
      ),
      )
    );
  }
  @override
  void dispose() {
_controller.dispose();
    super.dispose();
  }
}
