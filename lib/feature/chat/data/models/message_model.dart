import 'package:chat/feature/chat/domain/entity/message_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel{
   String id;
  final String content;
  final String sanderdId;
  final String sanderdName;
  final String roomId;
  final DateTime dateTime;

  MessageModel({
    this.id='',
    required this.content,
    required this.sanderdId,
    required this.sanderdName,
    required this.roomId,
    required this.dateTime});
  MessageModel.formJson(Map<String,dynamic>josn):this(
    id: josn['id'],
    content: josn['content'],
    sanderdId: josn['sanderdId'],
    sanderdName: josn['sanderdName'],
    roomId: josn['roomId'],
    dateTime: (josn['dateTime'] as Timestamp).toDate(),
  );
  Map<String,dynamic>toJson()=>{
    'id':id,
    'content':content,
    'sanderdId':sanderdId,
    'sanderdName':sanderdName,
    'roomId':roomId,
    'dateTime':FieldValue.serverTimestamp(),
  };
  MessageEntity toEntity()=>MessageEntity(
      content: content,
      sanderdId: sanderdId,
      sanderdName: sanderdName,
      roomId: roomId,
      dateTime: dateTime);
}
