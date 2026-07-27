import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return _HomePage();
  }
}

class _HomePage extends State<HomePage> {
  @override
  Widget build(BuildContext build) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.purple,
            /* backgroundImage:  AssetImage("assets/images/profil.jpg"), */
            child: Text("MD", style: TextStyle(color: Colors.white)),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: ListTile(
            title: Text(
              "Salut, Maxi ! 👋",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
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
              elevation: 4,
              child: ListTile(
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
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                onTap: () {
                  Navigator.pushNamed(context, "/categorie");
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
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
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
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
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
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                onTap: () {
                  Navigator.pushNamed(context, "/parametre");
                },
                leading: const CircleAvatar(
                  foregroundColor: Colors.blueGrey,
                  radius: 30,
                  child: Icon(Icons.settings),
                ),
                title: Text(
                  "Paramètres",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Personnalise l'application"),
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              Column(
                spacing: 12,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.purple,
                    /* backgroundImage:  AssetImage("assets/images/profil.jpg"), */
                    child: Text(
                      "MD",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Theme.of(
                          context,
                        ).textTheme.titleLarge?.fontSize,
                      ),
                    ),
                  ),
                  Text("Maxi Dollar"),
                ],
              ),
              const Divider(),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.home),
                title: Text("Acceuil"),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.book_online),
                title: Text("Categorie"),
                trailing: Text(
                  "12",
                  style: TextStyle(color: Colors.blueAccent),
                ),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.history),
                title: Text("Historique"),
              ),
              ListTile(
                onTap: () {},
                leading: Icon(Icons.settings),
                title: Text("Paramètre"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
