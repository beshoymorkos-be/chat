import 'package:chat/feature/chat/domain/entity/message_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/resuorces/app_theme.dart';

class RecievedMessage extends StatelessWidget {
  final MessageEntity message;
  const RecievedMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    print('bbbbbbb${message.sanderdName}');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(message.sanderdName,style:
          TextStyle(

            color: Colors.black26
          ),),
        SizedBox(height: 4,)
        ,
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(child: Container(

              padding:const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                  color: AppTheme.lightGrey,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  )
              ),
              child: Text(message.content,
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54
                ),
              ),
            )
            ),
            SizedBox(width: 16,),
            Text(DateFormat.jm().format(message.dateTime),style: TextStyle(
                color: Colors.black87,
                fontSize: 10
            ),)
          ],
        ),
      ],
    );
  }
}