import 'package:chat/feature/chat/domain/repository/message_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entity/message_entity.dart';
@lazySingleton
class GetMessageUseCase{
  final MessageRepository _repository;
  GetMessageUseCase(this._repository);
  Stream <List<MessageEntity>> call(String roomId)=>_repository.getRoomMessages(roomId);

}