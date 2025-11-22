import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class Model {
  final int id;
  final String name;
  final String email;
  final String phone;

  Model({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  factory Model.shapeJson(Map<dynamic, dynamic> json) {
    return Model(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      phone: json["phone"],
    );
  }
}

Future<Model> fetchpost() async {
  var url = "https://jsonplaceholder.typicode.com/users/1";

  // this is for parsing url to knowing the url
  final urlparesd = Uri.parse(url);

  // this reponse taking time to get the data from the json api link so thats why I await it
  final respons = await get(urlparesd);

  print(respons.body);

  if (respons.statusCode == 200) {
    final jsondata = jsonDecode(respons.body);

    return Model.shapeJson(jsondata);
  } else {
    throw Exception(" Error ! => ${respons.statusCode}");
  }
}

class TaskCode extends StatelessWidget {
  const TaskCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FutureBuilder(
                future: fetchpost(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Text("Error is given ${snapshot.error.toString()}");
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  }
                  if (snapshot.hasData) {
                    final data = snapshot.data!;
                    return Expanded(
                      child: Scaffold(
                        body: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "ID: ${data.id}",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "Name: ${data.name}",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "Email: ${data.email}",
                                style: TextStyle(fontSize: 18),
                              ),
                              Text(
                                "Phone: ${data.phone}",
                                style: TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  } else {
                    return throw Exception("Something went wrong");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
