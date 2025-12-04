import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_course/20/services.dart';

class Homesscreen extends StatefulWidget {
  const Homesscreen({super.key});

  @override
  State<Homesscreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homesscreen> {
  final FirestoreServices firestoreServices = FirestoreServices();
  TextEditingController textController = TextEditingController();

  void openNoteBox() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: TextField(
          controller: textController,
          decoration: InputDecoration(
            label: Text("Note"),
            hintText: "Enter title",
            border: OutlineInputBorder(),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              firestoreServices.addnote(textController.text);

              //clear the textController
              textController.clear();
              Navigator.pop(context);
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fire Base integertaion"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          openNoteBox();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
