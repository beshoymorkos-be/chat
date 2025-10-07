import 'package:chat/feature/chat/domain/entity/message_entity.dart';

abstract class ChatState{
}
class ChatIntial extends ChatState{}
class InsertMessageLoaded extends ChatState{}
class InsertMessageLoading extends ChatState{}
class InsertMessageError extends ChatState{
  final String message;
  InsertMessageError(this.message);
}
class GettMessageLoaded extends ChatState{
  final Stream<List<MessageEntity>> stream;
  GettMessageLoaded(this.stream);
}
class GettMessageLoading extends ChatState{}
class GettMessageError extends ChatState{
  final String message;
  GettMessageError(this.message);
}