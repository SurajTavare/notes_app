import 'package:flutter/material.dart';

class detailedNotes extends StatelessWidget {
  final String title;
  final String description;

  const detailedNotes({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey.shade300,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back),
                      ),
                      SizedBox(width: 60,),
                      Text(
                        title,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                      ),
                    ],
                  ),
                  SizedBox(height: 50),
                  Text(description,
                  style: TextStyle(
                    fontSize:25,
                  ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
