import 'package:chat/core/error/failure.dart';
import 'package:chat/feature/chat/domain/entity/message_entity.dart';
import 'package:dartz/dartz.dart';

import '../../data/models/message_model.dart';

abstract class MessageRepository{
  Future <void> insertMessagetoRoom(MessageModel messageModel);
  Stream<List<MessageEntity>> getRoomMessages(String roomId);
}