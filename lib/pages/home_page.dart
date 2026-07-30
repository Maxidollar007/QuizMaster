import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list_appflutter/helper/audio_players.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return _HomePage();
  }
}




class _HomePage extends State<HomePage> {
  

    //recuperation des informations
   String name="";
   String surname="";

   void getInformation() async{
    final SharedPreferences prefs =await SharedPreferences.getInstance();
    setState(() {
    name=prefs.getString("nom") ?? "A";
    surname=prefs.getString("surname") ?? "Z";
      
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
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
           CircleAvatar(
            radius: 40,
            backgroundColor: Colors.deepPurpleAccent,
            /* backgroundImage:  AssetImage("assets/images/profil.jpg"), */
            child: Text(" ${  name[0].toUpperCase()  }${surname[0].toUpperCase()} ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: ListTile(
            title: Text(
              "Salut, $name ! 👋",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
            subtitle: Text(
              "Prêt pour commencer un nouveau défi ",
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF6F5FA),
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(50),
            topRight: Radius.circular(12),
          ),
        ),
        margin: const EdgeInsets.only(top: 15),
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                onTap: () {
                  Navigator.pushNamed(context, "/playQuiz");
                },
                leading: const CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  radius: 30,
                  child: Icon(Icons.play_arrow_sharp),
                ),
                title: Text(
                  "Commencez un quiz",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Choisissez une categorie"),
                trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ),
            ),
            Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                onTap: () {   
                  /* Navigator.pushNamed(context, "/categorie"); */
                },
                leading: const CircleAvatar(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  radius: 30,
                  child: Icon(Icons.category_outlined),
                ),
                title: Text(
                  "Catégories",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Voir toutes les categories disponibles"),
                trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ),
            ),
            Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                onTap: () {
                  Navigator.pushNamed(context, "/historique");
                },
                leading: const CircleAvatar(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.green,
                  radius: 30,
                  child: Icon(Icons.history),
                ),
                title: Text(
                  "Historiques des scores",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Voir tes anciennes perfomances"),
                trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ),
            ),
            Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                onTap: () {
                  Navigator.pushNamed(context, "/question");
                },
                leading: const CircleAvatar(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.orange,
                  radius: 30,
                  child: Icon(Icons.add),
                ),
                title: Text(
                  "Gérer les questions",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Ajouter, modifier ou supprimer des questions"),
                trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ),
            ),
            Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                onTap: () {
                  Navigator.pushNamed(context, "/parametre");
                },
                leading: const CircleAvatar(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  radius: 30,
                  child: Icon(Icons.settings),
                ),
                title: Text(
                  "Paramètres",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Personnalise l'application"),
                trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  spacing: 12,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.deepPurpleAccent,
                      /* backgroundImage:  AssetImage("assets/images/profil.jpg"), */
                      child: Text(
                        "MD",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: Theme.of(
                            context,
                          ).textTheme.titleLarge?.fontSize,
                        ),
                      ),
                    ),
                    Text("Maxi Dollar", style: TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const Divider(),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.home, color: Colors.deepPurple),
                title: Text("Acceuil"),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.book_online, color: Colors.deepPurple),
                title: Text("Categorie"),
                trailing: Text(
                  "12",
                  style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold),
                ),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.history, color: Colors.deepPurple),
                title: Text("Historique"),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.settings, color: Colors.deepPurple),
                title: Text("Paramètre"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
