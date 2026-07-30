import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list_appflutter/helper/audio_players.dart';

class ParametrePage extends StatefulWidget {
  const ParametrePage({super.key});

  @override
  State<ParametrePage> createState() {
    return _ParametrePage();
  }
}

class _ParametrePage extends State<ParametrePage> {

  Future<void> resetApp() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.getString('nom') != null ||
        prefs.getString("surname") != null ||
        prefs.getString("gender") != null) {
      await prefs.clear();
    }

    await AudioPlayers.stopMusique();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, "/");
  }

  String name="";
  String surname="";
  bool? isOpen=false;

  void getInformation() async{
    final SharedPreferences prefs =await SharedPreferences.getInstance();
    setState(() {
    name=prefs.getString("nom") ?? "A";
    surname=prefs.getString("surname") ?? "Z";
    isOpen=prefs.getBool("isOpen");


    });
   }



   @override
  void initState() {
    super.initState();
    getInformation();
  }


  @override
  Widget build(BuildContext build) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),
      appBar: AppBar(
        title: Text("Paramètre", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20),
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurpleAccent.withOpacity(0.1),
                  foregroundColor: Colors.deepPurpleAccent,
                  radius: 30,
                  child: Icon(Icons.flutter_dash_outlined),
                ),
                subtitle: Text(
                  " $name $surname ",
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700),
                ),
                title: Text("Nom du Joueur", style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                trailing: IconButton(
                  onPressed: (){
                    //e
                  }, 
                icon: Icon(Icons.edit, color: Colors.deepPurpleAccent)
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Préférences",
              style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
              ),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.dark_mode_outlined, color: Colors.grey),
                    enabled: false,
                    title: Text("Thème"),
                    subtitle: Text('Pas encore disponible'),
                    trailing: Checkbox(
                      value: false,
                      activeColor: Colors.deepPurpleAccent,
                      onChanged: (value) {},
                    ),
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade200),
                  ListTile(
                    leading: Icon(
                      Icons.music_note_outlined,
                      color: Colors.deepPurpleAccent,
                    ),
                    title: Text("Son"),
                    trailing: Checkbox(
                      activeColor: Colors.deepPurpleAccent,
                      value: isOpen!=null && isOpen==true ? true : false, 
                      onChanged: (value) async{
                        final SharedPreferences prefs=await SharedPreferences.getInstance();
                        prefs.setBool("isOpen", !isOpen!);
                        setState(() {
                          isOpen=prefs.getBool("isOpen")!;
                        });

                        //voir pourauoi ce ne joue pa
                        if(isOpen ==true){
                          await AudioPlayers.playMusiqueLoop("quiz.pm3");
                        }else{
                          await AudioPlayers.dispose();

                        }
                      }
                      ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(indent: 50, endIndent: 50),
            const SizedBox(height: 20),
            Text(
              "Autres",
              style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
              ),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.import_export_outlined,
                      color: Colors.deepPurpleAccent,
                    ),
                    title: Text("Importer les questions"),
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade200),
                  ListTile(
                    leading: Icon(
                      Icons.import_export_sharp,
                      color: Colors.deepPurpleAccent,
                    ),
                    title: Text("Exporter les questions"),
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade200),
                  ListTile(
                    leading: Icon(Icons.info_rounded, color: Colors.deepPurpleAccent),
                    title: Text("A propos de l'application "),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(indent: 50, endIndent: 50),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: TextButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: Text("Etes-vous sûr ?"),
                        content: Text(
                          "Attention cette action est irreversible",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Annuler"),
                          ),
                          TextButton(
                            onPressed: () {
                              resetApp();
                            },
                            child: Text(
                              "Confirmer",
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                iconAlignment: IconAlignment.start,
                style: ButtonStyle(
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  backgroundColor: WidgetStatePropertyAll(Colors.redAccent),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  elevation: WidgetStatePropertyAll(0),
                ),
                label: Text('Renitialiser'),
                icon: Icon(Icons.restore),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
