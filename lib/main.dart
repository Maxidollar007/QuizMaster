import 'package:flutter/material.dart';
import 'package:todo_list_appflutter/pages/add_question_page.dart';
import 'package:todo_list_appflutter/pages/categorie_page.dart';
import 'package:todo_list_appflutter/pages/historique_page.dart';
import 'package:todo_list_appflutter/pages/home_page.dart';
import 'package:todo_list_appflutter/pages/loading_page.dart';
import 'package:todo_list_appflutter/pages/parametre_page.dart';
import 'package:todo_list_appflutter/pages/question_page.dart';
import 'package:todo_list_appflutter/pages/question_res_page.dart';
import 'package:todo_list_appflutter/pages/sign_up_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext build) {
    
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoadingPage(),
        '/home': (context) => HomePage(),
        '/categorie': (context) => CategoriePage(),
        '/parametre': (context) => ParametrePage(),
        '/playQuiz': (context) => QuestionPage(),
        '/question': (context) => QuestionResPage(),
        '/addQuestion':(context)=>AddQuestionPage(),
        '/signUpPage':(context)=>SignUpPage(),
        '/historique': (context) => HistoriquePage(),
      },
    );
  }
}
