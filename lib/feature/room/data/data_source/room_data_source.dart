import 'package:chat/core/error/app_exception.dart';
import 'package:chat/feature/chat/data/models/message_model.dart';
import 'package:chat/feature/room/data/models/room_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class RoomDataSource{
 static CollectionReference <RoomModel>getRoomsCollection()=>
  FirebaseFirestore.instance.collection('rooms').withConverter(
 fromFirestore:(snapshot, _) => RoomModel.fromJson(snapshot.data()!) ,
 toFirestore: (roomModel, _) => roomModel.toJson(),);
  Future<List<RoomModel>>getRooms()async {
  try {
   final roomCollections = getRoomsCollection();
   final qurySnap = await roomCollections.get();
   return qurySnap.docs.map((doc) => doc.data()).toList();
  } catch(e){
    throw RemoteException(e.toString());
  }
 }
 Future<void>creatRooms(RoomModel roomModel)async{
  try {
   final roomCollections = getRoomsCollection();
   final doc = roomCollections.doc();
   roomModel.id = doc.id;
   return doc.set(roomModel);
  }catch(e){
   throw RemoteException(e.toString());
  }
 }
static CollectionReference <MessageModel>getMessagesCollection(String roomId)=>
   getRoomsCollection().doc(roomId).collection('messages').withConverter(
       fromFirestore: (snapshot, _) =>MessageModel.formJson(snapshot.data()!) ,
       toFirestore: (messageModel, _) => messageModel.toJson(),);
   Future <void> insertMessagetoRoom(MessageModel messageModel)async{
   final messageCollection=getMessagesCollection(messageModel.roomId);
  final doc= messageCollection.doc();
  messageModel.id=doc.id;
  return doc.set(messageModel);
  }
   Stream<List<MessageModel>> getRoomMessages(String roomId){
   final messageCollection=getMessagesCollection(roomId);
   return messageCollection.orderBy('dateTime',).snapshots().map((qureySnaop)=>
       qureySnaop.docs.map((qureySnaop)=>qureySnaop.data()).toList());

  }
}