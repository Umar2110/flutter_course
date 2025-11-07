import 'package:flutter/material.dart';

class Staticgreeting extends StatefulWidget {
  const Staticgreeting({super.key, required this.name});

  final String name;

  @override
  State<Staticgreeting> createState() => _StaticgreetingState();
}

class _StaticgreetingState extends State<Staticgreeting> {
  @override
  Widget build(BuildContext context) {
    print('StaticGreeting build Called');
    return Text(
      widget.name,
      style: TextStyle(fontSize: 20, color: Colors.black),
    );
  }
}
