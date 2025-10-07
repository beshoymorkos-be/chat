
import 'package:chat/feature/chat/domain/use_case/get_message_use_case.dart';
import 'package:chat/feature/chat/domain/use_case/insert_message_use_case.dart';
import 'package:chat/feature/chat/presintiation/cubit/chat_state.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/message_model.dart';
@singleton
class ChatCubit extends Cubit<ChatState>{
  final GetMessageUseCase _getMessageUseCase;
  final InsertMessageUseCase _insertMessageUseCase;
  ChatCubit(this._getMessageUseCase, this._insertMessageUseCase):super(ChatIntial());


  Future<void>sendMessage(MessageModel messageModel)async{
    emit(InsertMessageLoading());
    try {
  await _insertMessageUseCase(messageModel);

      emit(InsertMessageLoaded());
    }catch(e){
      emit(InsertMessageError(e.toString()));
    }
  }
  Future<void>getMessage(String roomId )async{
    emit(GettMessageLoading());
    try{
      final stream=_getMessageUseCase(roomId);
      emit(GettMessageLoaded(stream));
    }catch(e){
      emit(GettMessageError(e.toString()));
    }


  }
  bool isMyMessage(String messageId,String currentId)=>messageId==currentId;
}