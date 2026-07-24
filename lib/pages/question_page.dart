import 'package:flutter/material.dart';
import 'package:todo_list_appflutter/widget/progress_bar_widget.dart';

class QuestionPage extends StatefulWidget{

  const QuestionPage({super.key});

  @override

  State<QuestionPage>createState(){
    return _QuestionPage();
  }

}

class _QuestionPage extends State<QuestionPage>{

  @override

  Widget build(BuildContext build){

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "QUIZ FLUTTER",
          style: TextStyle(
            fontWeight: FontWeight.w600
          ),
          ),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(
          top: 20.0
        ),
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            progessBar("Question 1/10", Colors.amber, 30), 
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(12)
              ),
              child: Text(
                "Quel est Widget qui est importanqkzfgdjmklqsgdfqskdjhgfazjdhazgiukdaz",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                ),
            ),
            const SizedBox(height: 10,),
            ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 20,
                child: Icon(Icons.flutter_dash_outlined),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    width: 1,
                    color: Colors.grey
                  )
                )
            ) ,
            const SizedBox(height: 10,),
            ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 20,
                child: Icon(Icons.flutter_dash_outlined),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    width: 1,
                    color: Colors.grey
                  )
                )
            ) ,
            const SizedBox(height: 10,),
            ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 20,
                child: Icon(Icons.flutter_dash_outlined),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    width: 1,
                    color: Colors.grey
                  )
                )
            ) ,
            const SizedBox(height: 10,),
            ListTile(
              onTap: (){},
              leading: CircleAvatar(
                foregroundColor: Colors.blue,
                radius: 20,
                child: Icon(Icons.flutter_dash_outlined),
              ),
              title: Text(
                "Flutter",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    width: 1,
                    color: Colors.grey
                  )
                )
            ) ,
            const SizedBox(height: 10,),
            TextButton(
              onPressed:(){}, 
              style: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(Colors.white) ,
                backgroundColor: WidgetStatePropertyAll(Colors.deepPurple), 
                elevation: WidgetStatePropertyAll(12)
              ),
              child: Text("Bonjour"),
              )
          ],
        ),
      )
    );

  }

}