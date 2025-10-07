class MessageEntity{
  String id;
  final String content;
  final String sanderdId;
  final String sanderdName;
  final String roomId;
  final DateTime dateTime;

  MessageEntity({
    this.id='',
    required this.content,
    required this.sanderdId,
    required this.sanderdName,
    required this.roomId,
    required this.dateTime});
}