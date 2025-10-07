import 'package:chat/feature/chat/data/models/message_model.dart';
import 'package:chat/feature/chat/domain/repository/message_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
@lazySingleton
class InsertMessageUseCase{
  final MessageRepository _repository;
  InsertMessageUseCase(this._repository);
  Future< void> call(MessageModel messageModel)=>_repository.insertMessagetoRoom(messageModel);
}