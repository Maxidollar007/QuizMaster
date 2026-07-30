import 'package:flutter/material.dart';

class CategoriePage extends StatefulWidget {
  const CategoriePage({super.key});

  @override
  State<CategoriePage> createState() {
    return _CategoriePage();
  }
}

class _CategoriePage extends State<CategoriePage> {
  @override
  Widget build(BuildContext build) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),
      appBar: AppBar(
        title: Column(
          spacing: 5,
          children: [
            const SizedBox(height: 5),
            Text("Categorie", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("Choisis une catégorie", style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
          ],
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  foregroundColor: Colors.blue,
                  radius: 28,
                  child: Icon(Icons.flutter_dash_outlined),
                ),
                title: Text(
                  "Flutter",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("20 questions", style: TextStyle(color: Colors.grey.shade600)),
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.red.withOpacity(0.1),
                  foregroundColor: Colors.red,
                  radius: 28,
                  child: Icon(Icons.dark_mode_outlined),
                ),
                title: Text(
                  "Dart",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("15 questions", style: TextStyle(color: Colors.grey.shade600)),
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.green.withOpacity(0.1),
                  foregroundColor: Colors.green,
                  radius: 28,
                  child: Icon(Icons.laptop_mac_sharp),
                ),
                title: Text(
                  "Informatiques",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("18 questions", style: TextStyle(color: Colors.grey.shade600)),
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.orange.withOpacity(0.1),
                  foregroundColor: Colors.orange,
                  radius: 28,
                  child: Icon(Icons.sports),
                ),
                title: Text(
                  "Sport",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("18 questions", style: TextStyle(color: Colors.grey.shade600)),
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.blueGrey.withOpacity(0.1),
                  foregroundColor: Colors.blueGrey,
                  radius: 28,
                  child: Icon(Icons.light_mode_outlined),
                ),
                title: Text(
                  "Culture générale",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("15 questions", style: TextStyle(color: Colors.grey.shade600)),
                trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
