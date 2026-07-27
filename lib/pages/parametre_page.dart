import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ParametrePage extends StatefulWidget {
  const ParametrePage({super.key});

  @override
  State<ParametrePage> createState() {
    return _ParametrePage();
  }
}

void resetApp() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  if (prefs.getString('nom') != null ||
      prefs.getString("surname") != null ||
      prefs.getString("gender") != null) {
    prefs.remove("name");
    prefs.remove("surname");
    prefs.remove("gender");
  }
}

class _ParametrePage extends State<ParametrePage> {
  @override
  Widget build(BuildContext build) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Paramètre", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20),
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              color: Colors.white,
              elevation: 4,
              child: ListTile(
                onTap: () {},
                leading: CircleAvatar(
                  foregroundColor: Colors.blue,
                  radius: 30,
                  child: Icon(Icons.flutter_dash_outlined),
                ),
                subtitle: Text(
                  "ALEX",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                title: Text("Nom du Joeur"),
                trailing: Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Préférences",
              style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                boxShadow: [BoxShadow()],
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.dark_mode_outlined, color: Colors.grey),
                    enabled: false,
                    title: Text("Thème"),
                    subtitle: Text('Pas encore disponible'),
                    trailing: Checkbox(value: false, onChanged: (value) {}),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.music_note_outlined,
                      color: Colors.grey,
                    ),
                    title: Text("Son"),
                    trailing: Checkbox(value: true, onChanged: (value) {}),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            const Divider(indent: 50, endIndent: 50),
            const SizedBox(height: 5),
            Text(
              "Autres",
              style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                boxShadow: [BoxShadow()],
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.import_export_outlined, color: Colors.grey),
                    title: Text("Importer les questions"),
                  ),
                  ListTile(
                    leading: Icon(Icons.import_export_sharp, color: Colors.grey),
                    title: Text("Exporter les questions"),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.info_rounded,
                      color: Colors.grey,
                    ),
                    title: Text("A propos de l'application "),
                  ),
                ],
              ),
            ),
            const Divider(indent: 50, endIndent: 50),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {},
                iconAlignment: IconAlignment.start,
                style: ButtonStyle(
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  backgroundColor: WidgetStatePropertyAll(Colors.redAccent),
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
