import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list_appflutter/helper/audio_players.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() {
    return _SignUpPage();
  }
}

class _SignUpPage extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameKey = TextEditingController();
  final _surNameKey = TextEditingController();
  String valueDrop = "M";

  /* Regex */
  final reGex = RegExp(r'^[a-zA-Z]+$');

  //Inserer les données temporaitement
  void stockPreferences(String nom, String surname, String gender) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("nom", nom);
    prefs.setString("surname", surname);
    prefs.setString("gender", gender);

  }

 /*  @override
  void initState() {
    super.initState();
    audio.playMusiqueLoop("quiz.mp3");
  } */

  @override
  Widget build(BuildContext build) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Center(
              child: Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadiusGeometry.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 237, 233, 245),
                      radius: 60,
                      child: valueDrop=="F"? 
                      const Icon(
                        Icons.girl_outlined,
                        size: 80,
                        color: Colors.deepPurple,
                      ): 
                      const Icon(
                        Icons.boy_outlined,
                        size: 80,
                        color: Colors.deepPurple,
                      )
                      ,
                    ),
                    const SizedBox(height: 24),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nom : ",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nameKey,
                      validator: (String? value) {
                        if (value == null) {
                          return "Inserer les éléments";
                        } else if (!reGex.hasMatch(value)) {
                          return "Caractère non pris en charge";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: "Entrer votre nom",
                        focusColor: Colors.deepPurple,
                        floatingLabelStyle: TextStyle(color: Colors.deepPurple),
                        suffixIcon: Icon(Icons.person_3_outlined, color: Colors.deepPurple),
                        prefixStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.deepPurple, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Prénom : ",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _surNameKey,
                      validator: (String? value) {
                        if (value == null) {
                          return "Inserer les éléments";
                        } else if (!reGex.hasMatch(value)) {
                          return "Caractère non pris en charge";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        labelText: "Entrer votre prénom",
                        floatingLabelStyle: TextStyle(color: Colors.deepPurple),
                        suffixIcon: Icon(Icons.person_2_outlined, color: Colors.deepPurple),
                        prefixStyle: TextStyle(color: Colors.grey),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.deepPurple, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Sexe ",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                      ),
                    ),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      initialValue: valueDrop,
                      decoration: InputDecoration(
                        helperText: "Selectionner votre sexe",
                        suffixIcon: Icon(Icons.wc, color: Colors.deepPurple),
                        hintText: "Sexe",
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.deepPurple, width: 1.5),
                        ),
                      ),
                      items: [
                        DropdownMenuItem(value: "M", child: Text("Homme")),
                        DropdownMenuItem(value: "F", child: Text("Femme")),
                      ],
                      onChanged: (value) {
                        valueDrop = value!;
                      },
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.deepPurple,
                          ),
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                          elevation: WidgetStatePropertyAll(3),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          textStyle: WidgetStatePropertyAll(
                            TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            stockPreferences(
                              _nameKey.text,
                              _surNameKey.text,
                              valueDrop,
                            );
                            _nameKey.clear();
                            _surNameKey.clear();
                            Navigator.pushReplacementNamed(context, "/home");
                          }
                        },
                        child: Text("Soumettre"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
