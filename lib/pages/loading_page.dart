
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list_appflutter/helper/audio_players.dart';
import 'package:todo_list_appflutter/pages/sign_up_page.dart';

class LoadingPage extends StatefulWidget{
  
  const LoadingPage({super.key});

  @override
  State<LoadingPage>createState(){
    return _LoadingPage();
  }

}


class _LoadingPage extends State<LoadingPage>{

 /*  bool _isUser=false;

  // verifier si l'inforlmation est déjà enregistré

  Future<bool> verifyInformation() async{
    final SharedPreferences prefs=await SharedPreferences.getInstance();
    if(prefs.getString("nom")!.isNotEmpty){
      print(prefs.getString("nom"));
      return true;
    }
    return false;
  } */



  Future <void>verifyUser()async{
    //instaciation 
    final SharedPreferences prefs =await SharedPreferences.getInstance();


    // recuperation des informatins
    String? userName=prefs.getString("nom");
    bool? isOpen=prefs.getBool("isOpen");
   /*  bool? isDark=prefs.getBool("isDark"); */

 
    if (isOpen == null) {
      prefs.setBool("isOpen", true);
      await AudioPlayers.playMusiqueLoop("quiz.mp3");
    } else if (isOpen == true) {
      await AudioPlayers.playMusiqueLoop("quiz.mp3");
    } else {
      print("Stop la musique ");
      await AudioPlayers.stopMusique();
    }




    //attendre 2 secons avant la redirection
    await Future.delayed(
      const Duration(seconds:  2)
    );

    // eviter les erreurs afin de verifier si l'utilisateur existe
    if(!mounted) return ;

    if(userName !=null ){
      Navigator.pushReplacementNamed(
        context, 
        "/home"
        );
        return ;
    }
      Navigator.pushReplacementNamed(
        context, 
        "/signUpPage"
        );
        return ;

  }


  

  @override
  void initState() {
    super.initState();
    verifyUser();
  }


/*  Future<Timer> loadAnimation()async{
    return Timer(
      const Duration(seconds: 4),
      onLoader
    );
  }
 */

  void onLoader(){
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context)=>SignUpPage()
      )
    );
    
  }
  

  @override
  Widget build(BuildContext build){
    return Scaffold(
      body: Center(
        child: Lottie.asset("assets/lottie/animation.json"),
      ),
    );
  }

}