
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:todo_list_appflutter/pages/sign_up_page.dart';

class LoadingPage extends StatefulWidget{
  
  const LoadingPage({super.key});

  @override
  State<LoadingPage>createState(){
    return _LoadingPage();
  }

}


class _LoadingPage extends State<LoadingPage>{

  @override
  void initState() {
    super.initState();
    loadAnimation();
  }


 Future<Timer> loadAnimation()async{
    return Timer(
      const Duration(seconds: 4),
      onLoader
    );
  }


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