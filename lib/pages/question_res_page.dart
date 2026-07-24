import 'package:flutter/material.dart';

class QuestionResPage extends StatefulWidget {
  const QuestionResPage({super.key});

  @override
  State<QuestionResPage> createState() {
    return _QuestionResPage();
  }
}

class _QuestionResPage extends State<QuestionResPage> {

  @override
  Widget build(BuildContext build) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 230, 226, 226),
        title: Text("Questions"),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            Row(
              spacing: 5.0,
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Rechercher une question",
                      hintStyle: TextStyle(
                        color: Colors.grey
                      ),
                      prefixIconColor: Colors.grey,
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(
                          color: Colors.grey
                        )
                      )
                    ),
                  )
                ),
                IconButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.deepPurpleAccent),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(Radius.circular(10))
                       )
                    )
                  ),
                  color: Colors.white,
                  onPressed: (){
                    Navigator.pushNamed(
                      context, 
                    '/addQuestion'
                    );
                  },
                  icon:Icon(
                    Icons.add
                    )
                )
              ],
            ),
            const SizedBox(height: 10,),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
              child: ExpansionTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                tilePadding: EdgeInsets.symmetric(
                  horizontal: 16
                ),
                childrenPadding: EdgeInsets.all(16),
              title: Text(
                "Quel Widget est immutable en flutetr",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
                leading: Icon(Icons.tab),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Chip(
                      side: BorderSide.none,
                      labelStyle: TextStyle(
                        color: Colors.blueAccent
                      ),
                      label: Text("Flutter"),
                      ),
                  )
                ],
            )
            )
          ],
        ),
      )
    );
  }
}
