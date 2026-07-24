import 'package:flutter/material.dart';

class HistoriquePage extends StatefulWidget{

  const HistoriquePage({super.key}); 

  @override
  State<HistoriquePage> createState(){
    return _HistoriquePage();
  }
}

class _HistoriquePage extends State<HistoriquePage>{

  @override
  Widget build(BuildContext build){

    return Scaffold(
      
      appBar: AppBar(
        title: Text(
          "Historique des scores",
          style: TextStyle(
            fontWeight: FontWeight.bold
          ),
          ),
        centerTitle: true,
      ),
      body: Container(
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
                radius: 15,
                child: Text("1"),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("20 questions"),
              trailing: Row(
                spacing: 5.0,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "8/10",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15
                    ),
                    ),
                  Icon(
                    Icons.emoji_emotions,
                    color: Colors.amber,
                    )
                ],
              )
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 15,
                child: Text("1"),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("20 questions"),
              trailing: Row(
                spacing: 5.0,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "8/10",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15
                    ),
                    ),
                  Icon(
                    Icons.emoji_emotions,
                    color: Colors.amber,
                    )
                ],
              )
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 15,
                child: Text("1"),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("20 questions"),
              trailing: Row(
                spacing: 5.0,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "8/10",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15
                    ),
                    ),
                  Icon(
                    Icons.emoji_emotions,
                    color: Colors.amber,
                    )
                ],
              )
            ) ,
            ),
            Card(
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 15,
                child: Text("1"),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              subtitle: Text("20 questions"),
              trailing: Row(
                spacing: 5.0,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "8/10",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15
                    ),
                    ),
                  Icon(
                    Icons.emoji_emotions,
                    color: Colors.amber,
                    )
                ],
              )
            ) ,
            ),
          ],
        ),
      ),

    );
  }

}