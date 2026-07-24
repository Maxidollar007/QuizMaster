import 'package:flutter/material.dart';

class CategoriePage extends StatefulWidget{

  const CategoriePage({super.key}); 

  @override
  State<CategoriePage> createState(){
    return _CategoriePage();
  }
}

class _CategoriePage extends State<CategoriePage>{

  @override
  Widget build(BuildContext build){

    return Scaffold(
      
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 230, 226, 226),
        title: Column(
          spacing: 12,
          children: [
            Text("Categorie"),
            Text(
              "Choisis une catégorie",
              style: TextStyle(
                fontSize: 20
              ),
              ),
          ],
        ),
        centerTitle: true,
      ),
      body: Container(
        color: const Color.fromARGB(255, 230, 226, 226),
        margin: EdgeInsets.only(
          top : 20
        ),
        padding: EdgeInsets.all(12),
         child: ListView(
          children: [
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 30,
                child: Icon(Icons.flutter_dash_outlined),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("20 questions"),
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.red,
                radius: 30,
                child: Icon(Icons.dark_mode_outlined),
              ),
              title: Text(
                "Dart",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("15 questions"),
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.green,
                radius: 30,
                child: Icon(Icons.laptop_mac_sharp),
              ),
              title: Text(
                "Informatiques",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("18 questions"),
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.orange,
                radius: 30,
                child: Icon(Icons.sports),
              ),
              title: Text(
                "Sport",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("18 questions"),
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blueGrey,
                radius: 30,
                child: Icon(Icons.light_mode_outlined),
              ),
              title: Text(
                "Culture générale",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("15 questions"),
            ) ,
            ),

          ],
        ),
      ),

    );
  }

}