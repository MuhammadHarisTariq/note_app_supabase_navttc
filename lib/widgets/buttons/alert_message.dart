import 'package:flutter/material.dart';

class AlertMessage extends StatelessWidget {
  final Icon? icon;
  String? text;
  AlertMessage({super.key, this.icon, this.text});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Icon(Icons.warning),
      title: Text(text!),
    );
  }
}
