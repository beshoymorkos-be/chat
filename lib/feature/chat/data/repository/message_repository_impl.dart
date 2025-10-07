import 'package:chat/core/error/app_exception.dart';
import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/chat/data/models/message_model.dart';
import 'package:chat/feature/chat/domain/entity/message_entity.dart';
import 'package:chat/feature/chat/domain/repository/message_repository.dart';
import 'package:chat/feature/room/data/data_source/room_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as:MessageRepository )
class MessageRepositoryImpl implements MessageRepository{
  final RoomDataSource _dataSource;
  MessageRepositoryImpl(this._dataSource);
  @override
  Stream< List<MessageEntity>> getRoomMessages(String roomId) {
    try{
     final result=_dataSource.getRoomMessages(roomId);

      return result.map(
          (message)=>message.map((m)=>m.toEntity()).toList()
      );
    } catch(e){
     throw (e.toString());
             }
  }

  @override
  Future< void> insertMessagetoRoom(MessageModel messageModel) async{
try{
  return _dataSource.insertMessagetoRoom(messageModel);
} catch(e){

throw (e.toString());
}
  }

}