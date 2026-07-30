import 'package:flutter/material.dart';

class HistoriquePage extends StatefulWidget {
  const HistoriquePage({super.key});

  @override
  State<HistoriquePage> createState() {
    return _HistoriquePage();
  }
}

class _HistoriquePage extends State<HistoriquePage> {
  @override
  Widget build(BuildContext build) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FA),
      appBar: AppBar(
        title: const Text(
          "Historique des scores",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20),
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onTap: () {},
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  foregroundColor: Colors.blue,
                  radius: 20,
                  child: Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                title: Text(
                  "Flutter",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("20 questions", style: TextStyle(color: Colors.grey.shade600)),
                trailing: Row(
                  spacing: 5.0,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "8/10",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Icon(Icons.emoji_emotions, color: Colors.amber),
                  ],
                ),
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
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  foregroundColor: Colors.blue,
                  radius: 20,
                  child: Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                title: Text(
                  "Flutter",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("20 questions", style: TextStyle(color: Colors.grey.shade600)),
                trailing: Row(
                  spacing: 5.0,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "8/10",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Icon(Icons.emoji_emotions, color: Colors.amber),
                  ],
                ),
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
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  foregroundColor: Colors.blue,
                  radius: 20,
                  child: Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                title: Text(
                  "Flutter",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("20 questions", style: TextStyle(color: Colors.grey.shade600)),
                trailing: Row(
                  spacing: 5.0,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "8/10",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Icon(Icons.emoji_emotions, color: Colors.amber),
                  ],
                ),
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
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  foregroundColor: Colors.blue,
                  radius: 20,
                  child: Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                title: Text(
                  "Flutter",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("20 questions", style: TextStyle(color: Colors.grey.shade600)),
                trailing: Row(
                  spacing: 5.0,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "8/10",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Icon(Icons.emoji_emotions, color: Colors.amber),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
