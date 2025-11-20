import 'package:flutter/material.dart';
import 'package:flutter_course/10/theme_provider.dart';
import 'package:flutter_course/14test/theme.dart';
import 'package:provider/provider.dart';

class Forum extends StatefulWidget {
  Forum({super.key});

  @override
  State<Forum> createState() => _ForumState();
}

class _ForumState extends State<Forum> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController paswordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final themeController = Provider.of<ThemeProvider>(context);
    final thm = themeController.isDark ? LightTheme.theme : DarkTheme.theme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Login Page'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              themeController.toggleTheme();
            },
            icon: Icon(
              themeController.isDark ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.only(top: 40, left: 20, right: 20),
        child: Container(
          height: screenHeight * 0.7,
          width: screenWidth * 0.9,
          decoration: BoxDecoration(
            color: thm.canvasColor,
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.all(Radius.circular(25)),
            boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 20)],
          ),
          child: Center(
            child: Container(
              padding: EdgeInsets.only(top: 20, bottom: screenHeight * 0.18),
              child: Form(
                key: _formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text("Login", style: thm.textTheme.titleLarge),

                    Column(
                      children: [
                        textField(emailcontroller, "Email"),
                        textField(
                          paswordcontroller,
                          "password",
                          notvisibility: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

textField(ctrl, name, {notvisibility = false}) {
  return Container(
    padding: const EdgeInsets.only(left: 12, right: 9, top: 12, bottom: 12),
    child: TextFormField(
      controller: ctrl,
      decoration: InputDecoration(
        labelText: name,
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.emailAddress,
      obscureText: notvisibility,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter $name";
        }

        if (name.toLowerCase() == "password" && value.length < 10) {
          return "Password must be at least 10 characters long";
        }

        if (name.toLowerCase() == "email" && !value.contains("@")) {
          return "Enter a valid email address";
        }

        return null; // ✅ valid input
      },
    ),
  );
}
