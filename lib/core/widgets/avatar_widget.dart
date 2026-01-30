import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  final String? url;
  const AvatarWidget({super.key, this.url});
  @override
  Widget build(BuildContext context) => const CircleAvatar();
}
