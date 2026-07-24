import 'package:flutter/material.dart';

class ParametrePage extends StatefulWidget {
  const ParametrePage({super.key});

  @override
  State<ParametrePage> createState() {
    return _ParametrePage();
  }
}

class _ParametrePage extends State<ParametrePage> {

  @override
  Widget build(BuildContext build) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Paramètre",
          style: TextStyle(
            fontWeight: FontWeight.bold
          ),
          ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              color: Colors.white,
              elevation: 4,
              child: ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 30,
                child: Icon(Icons.flutter_dash_outlined),
              ),
              subtitle: Text(
                "ALEX",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
              title: Text("Nom du Joeur"),
              trailing: Icon(Icons.edit),
            ) ,
            ),
            const SizedBox(height: 20,),
            Text(
                "Préférences",
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold
                )
            ),
            const SizedBox(height: 20,),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    
                  )
                ],
                borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.dark_mode_outlined,
                      color: Colors.grey,
                      ),
                      title: Text("Thème"),
                      trailing: Checkbox(
                        value: false, 
                        onChanged: (value){

                        }
                        ),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.music_note_outlined,
                      color: Colors.grey,
                      ),
                      title: Text("Son"),
                      trailing: Checkbox(
                        value: true, 
                        onChanged: (value){

                        }
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5,),
            const Divider(),
            const SizedBox(height: 5,),
            Text(
                "AUtres",
                style: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.bold
                )
            ),
            const SizedBox(height: 20,),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    
                  )
                ],
                borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.dark_mode_outlined,
                      color: Colors.grey,
                      ),
                      title: Text("Exporter les questions"),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.dark_mode_outlined,
                      color: Colors.grey,
                      ),
                      title: Text("Importer les question"),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.music_note_outlined,
                      color: Colors.grey,
                      ),
                      title: Text("A propos de l'application "),
                  ),
                ],
              ),
            ),
            
          ],
        ),
      )
    );
  }
}
