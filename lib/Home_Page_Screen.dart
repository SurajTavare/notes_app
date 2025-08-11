import 'package:flutter/material.dart';
import 'package:notes/detailed_notes.dart';

import 'DBHelper.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController updateTitleController = TextEditingController();
  TextEditingController updateDescriptionController = TextEditingController();
  DBHelper? myDB;
  List<Map<String, dynamic>> myNotes = [];

  void getNotes() async {
    myNotes = await myDB!.getNotes();
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myDB = DBHelper.getInstacnce;
    getNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "NOTES",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: myNotes.isNotEmpty
          ? ListView.builder(
              itemCount: myNotes.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return detailedNotes(
                              title: myNotes[index]['title'],
                              description: myNotes[index]['description'],
                            );
                          },
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                updateTitleController.text =
                                    myNotes[index]['title'];
                                updateDescriptionController.text =
                                    myNotes[index]['description'];
                                return AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  title: Text(
                                    "Update Note",
                                    style: TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextField(
                                        controller: updateTitleController,
                                        textInputAction: TextInputAction.next,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      TextField(
                                        maxLines: 5,
                                        controller: updateDescriptionController,
                                        textInputAction: TextInputAction.done,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  actions: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue.shade300,
                                      ),
                                      onPressed: () {
                                        myDB!.updateNote(
                                          updateTitleController.text,
                                          updateDescriptionController.text,
                                          myNotes[index]['id'],
                                        );
                                        getNotes();
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            backgroundColor: Colors.green,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            behavior: SnackBarBehavior.floating,
                                            content: Text(
                                              "Title Updated Successfully",
                                            ),
                                          ),
                                        );
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        "Update",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                      ),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        "Cancel",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.edit, color: Colors.blue, size: 25),
                        ),
                        IconButton(
                          onPressed: () {
                            myDB!.deleteNote(myNotes[index]['id']);
                            getNotes();
                          },
                          icon: Icon(Icons.delete, color: Colors.red, size: 25),
                        ),
                      ],
                    ),

                    leading: Text(
                      '${index + 1}',
                      style: TextStyle(color: Colors.blue),
                    ),
                    title: Text(
                      '${myNotes[index]['title']}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${myNotes[index]['description']}',
                      style: TextStyle(fontSize: 15),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Text(
                "No Notes Yet",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade500,
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (sheetContext) {
              return Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    TextField(
                      controller: titleController,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: "Enter Title",
                        label: Text(
                          "Title *",
                          style: TextStyle(color: Colors.red[400]),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: descriptionController,
                      textInputAction: TextInputAction.done,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: "Enter Description",
                        label: Text("description"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            if (titleController.text.isNotEmpty) {
                              myDB!.addNote(
                                title: titleController.text,
                                description: descriptionController.text,
                              );
                              getNotes();
                              titleController.clear();
                              descriptionController.clear();
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Note Added"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            } else {
                              Navigator.pop(context);
                              titleController.clear();
                              descriptionController.clear();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Please Enter Title"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          child: Text(
                            "Add Note",
                            style: TextStyle(fontSize: 20, color: Colors.blue),
                          ),
                        ),
                        SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: () {
                            titleController.clear();
                            descriptionController.clear();
                            Navigator.pop(context);
                          },
                          child: Text(
                            "cancel",
                            style: TextStyle(fontSize: 20, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Icon(Icons.add, size: 50),
      ),
    );
  }
}
