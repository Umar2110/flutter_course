import 'package:flutter/material.dart';
import 'package:flutter_course/14test/controller_preference.dart';
import 'package:flutter_course/19/db_helper.dart';

import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //error msg
  String errormsg = "";
  // text controller
  TextEditingController TitleController = TextEditingController();
  TextEditingController DescController = TextEditingController();

  //Data Base calling
  List<Map<String, dynamic>> allnotes = [];
  DBHelper? dbRef;

  void initState() {
    super.initState();
    dbRef = DBHelper.getInstence;
    getnotes();
  }

  void getnotes() async {
    allnotes = await dbRef!.getAllnote();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final themecontroller = context.watch<ControllerPreference>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Notes"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              themecontroller.togglingtheme();
            },
            icon: Icon(
              themecontroller.isdarrk ? Icons.dark_mode : Icons.light_mode,
            ),
          ),
        ],
      ),

      body: Center(
        child: allnotes.isNotEmpty
            ? ListView.builder(
                itemCount: allnotes.length,
                itemBuilder: (_, index) {
                  return Container(
                    height: 70,
                    width: double.infinity,
                    child: InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return viewData(
                              title: allnotes[index][DBHelper.COLUMN_TITLE],
                              desc: allnotes[index][DBHelper.COLUMN_DESC],
                            );
                          },
                        );
                      },
                      child: ListTile(
                        leading: Text(
                          '${allnotes[index][DBHelper.COLUMN_Sno]}',
                        ),
                        title: Text(
                          allnotes[index][DBHelper.COLUMN_TITLE],
                          style: TextStyle(fontSize: 20),
                        ),
                        subtitle: Text(allnotes[index][DBHelper.COLUMN_DESC]),
                        trailing: Container(
                          width: 100,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                onPressed: () {
                                  TitleController.text =
                                      allnotes[index][DBHelper.COLUMN_TITLE];
                                  DescController.text =
                                      allnotes[index][DBHelper.COLUMN_DESC];
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (_) {
                                      return getbottomsheet(
                                        context,
                                        isupdate: true,
                                        sno:
                                            allnotes[index][DBHelper
                                                .COLUMN_Sno],
                                      );
                                    },
                                  );
                                },
                                icon: Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () async {
                                  bool check = await dbRef!.deletNote(
                                    sno: allnotes[index][DBHelper.COLUMN_Sno],
                                  );
                                  if (check) {
                                    getnotes();
                                  } else {
                                    Navigator.pop(context);
                                  }
                                },
                                icon: Icon(Icons.delete),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              )
            : Center(child: Text('No Data yet')),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          TitleController.clear();
          DescController.clear();
          // defining error msg
          errormsg = "";
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return getbottomsheet(context);
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  ////BottomeSheet Widget
  Widget getbottomsheet(
    BuildContext context, {
    bool isupdate = false,
    int sno = 0,
  }) {
    return Container(
      height: double.infinity,
      width: double.infinity,

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              isupdate ? "Update Note" : "Add Note",
              style: TextStyle(
                color: Colors.black,
                fontSize: 29,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),

            TextFormField(
              controller: TitleController,
              decoration: InputDecoration(
                hintText: "Enter Title",
                label: Text('Title'),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: DescController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Enter Desc",
                label: Text('Description'),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      // backgroundColor: Colors.deepPurple,
                      side: BorderSide(color: Colors.purpleAccent, width: 1),
                    ),
                    onPressed: () async {
                      var title = TitleController.text;
                      var desc = DescController.text;
                      if (title.isNotEmpty && desc.isNotEmpty) {
                        bool check = isupdate
                            ? await dbRef!.updateNote(
                                Title: title,
                                Desc: desc,
                                sno: sno,
                              )
                            : await dbRef!.addNote(
                                mTitle: TitleController.value.text,
                                mDesc: DescController.value.text,
                              );
                        if (check) {
                          getnotes();
                          Navigator.pop(context);
                        }
                      } else {
                        setState(() {
                          errormsg = "* Fields should'nt be empty";
                        });
                      }
                    },
                    child: Text(isupdate ? "Update" : "Add Note"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      // backgroundColor: Colors.deepPurple,
                      side: BorderSide(color: Colors.purpleAccent, width: 1),
                    ),

                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),
            erormsg(),
          ],
        ),
      ),
    );
  }

  Widget erormsg() {
    final eror = Text(errormsg, style: TextStyle(color: Colors.red));
    // setState(() {});
    return eror;
  }

  Widget viewData({required String title, required String desc}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Title : ${title}", style: TextStyle(fontSize: 20)),
          Text("Desc : ${desc}", style: TextStyle(fontSize: 20)),
          Expanded(child: SizedBox()),
          TextButton(
            style: TextButton.styleFrom(minimumSize: Size(80, 40)),
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Close"),
          ),
        ],
      ),
    );
  }
}
