import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    prefs.setBool("isOpen", true);
    prefs.setBool("isDark", false);
  }

  @override
  Widget build(BuildContext build) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Center(
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 211, 211, 211),
                      radius: 60,
                      child: valueDrop=="M"? 
                      const Icon(
                        Icons.girl_outlined,
                        size: 80,
                        color: Colors.grey,
                      ): 
                      const Icon(
                        Icons.boy_outlined,
                        size: 80,
                        color: Colors.grey,
                      )
                      ,
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nom : ",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 5),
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
                        floatingLabelStyle: TextStyle(color: Colors.black),
                        suffixIcon: Icon(Icons.person_3_outlined),
                        prefixStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Prénom : ",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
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
                          horizontal: 12,
                          vertical: 12,
                        ),
                        labelText: "Entrer votre prénom",
                        suffixIcon: Icon(Icons.person_2_outlined),
                        prefixStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Sexe ",
                        textAlign: TextAlign.left,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 5),
                    DropdownButtonFormField<String>(
                      initialValue: valueDrop,
                      decoration: InputDecoration(
                        helperText: "Selectionner votre sexe",
                        suffixIcon: Icon(Icons.wc),
                        hintText: "Sexe",
                      ),
                      items: [
                        DropdownMenuItem(value: "M", child: Text("Homme")),
                        DropdownMenuItem(value: "F", child: Text("Femme")),
                      ],
                      onChanged: (value) {
                        valueDrop = value!;
                      },
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.deepPurple,
                          ),
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            stockPreferences(
                              _nameKey.text,
                              _surNameKey.text,
                              valueDrop,
                            );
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
