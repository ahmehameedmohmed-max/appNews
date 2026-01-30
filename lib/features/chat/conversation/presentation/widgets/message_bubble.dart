import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  const MessageBubble({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Container(padding: EdgeInsets.all(8), child: Text(text));
}
