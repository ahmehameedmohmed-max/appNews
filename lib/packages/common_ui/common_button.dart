import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const CommonButton({super.key, required this.label, this.onTap});
  @override
  Widget build(BuildContext context) => ElevatedButton(onPressed: onTap, child: Text(label));
}
