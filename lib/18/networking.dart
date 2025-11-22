// Simple Model: Represents the data we get from API
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_course/18/task.dart';
import 'package:http/http.dart' as http;

class PostModel {
  final int id;
  final String title;
  final String body;

  PostModel({required this.id, required this.title, required this.body});

  // Convert JSON → Dart object
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(id: json['id'], title: json['title'], body: json['body']);
  }
}

class ApiExamplePage extends StatelessWidget {
  // STEP 1: Async function to fetch data
  Future<PostModel> fetchPost() async {
    // API URL
    final url = Uri.parse("https://jsonplaceholder.typicode.com/posts/1");

    // STEP 2: Make GET call
    final response = await http.get(url);

    // STEP 3: Check success
    if (response.statusCode == 200) {
      // STEP 4: Convert JSON string → Map
      final jsonData = jsonDecode(response.body);

      // STEP 5: Convert Map → PostModel
      return PostModel.fromJson(jsonData);
    } else {
      throw Exception("Failed to load data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Networking Example")),

      // FutureBuilder handles loading + success + error
      body: FutureBuilder<PostModel>(
        future: fetchPost(), // Call the function

        builder: (context, snapshot) {
          // 1️⃣ LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          // 2️⃣ ERROR
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          // 3️⃣ SUCCESS
          if (snapshot.hasData) {
            final data = snapshot.data!;
            // print("${data.id} ${data.title} ${data.body}");

            return Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ID: ${data.id}", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text(
                    "Title:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(data.title),
                  SizedBox(height: 10),
                  Text(
                    "Body:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => TaskCode()),
                      );
                    },
                    child: Text(data.body),
                  ),
                ],
              ),
            );
          }

          return SizedBox();
        },
      ),
    );
  }
}
