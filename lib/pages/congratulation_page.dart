import 'package:flutter/material.dart';

class CongratulationPage extends StatefulWidget{

  const CongratulationPage({super.key});

  @override
  State<CongratulationPage> createState(){
    return _CongratulationPage();
  }

}

class _CongratulationPage extends State<CongratulationPage>{

  @override

  Widget build(BuildContext build ){

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.deepPurpleAccent
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.emoji_events,
                  size: 120,
                  color: Colors.amber,
                ),
                const SizedBox(height: 20,),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  width: double.infinity,
                  child: Column(
                    spacing: 5.0,
                    children: [
                      Text(
                        "Bravo ! ",
                        style:  TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold
                        ),
                        ),
                      Text(
                        "Vous avze terminés le quiz ",
                        textAlign: TextAlign.center,
                        style:  TextStyle(
                          fontSize: 15,
                        ),
                        )
                    ],
                  ) ,
                ),
                const SizedBox(height: 25,),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.purple),
                      foregroundColor: WidgetStatePropertyAll(Colors.white),
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.all(
                          12
                        )
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12)
                          )
                      )
                    ),
                    onPressed: (){},
                    child: Row(
                      spacing: 5.0,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.replay_outlined), 
                        Text("Rejouer")
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 5,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.white),
                      foregroundColor: WidgetStatePropertyAll(Colors.purple),
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.all(
                          12
                        )
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12)
                          )
                      )
                    ),
                    onPressed: (){},
                    child: Row(
                      spacing: 5.0,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.home), 
                        Text("Retour à la page d'acceuil ")
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 5,),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.white),
                      padding: WidgetStatePropertyAll(
                        EdgeInsets.all(
                          12
                        )
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12)
                          )
                      )
                    ),
                    onPressed: (){},
                    child: Row(
                      spacing: 5.0,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history_edu_outlined), 
                        Text("Voir historique")
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ),
      ),
    );

  }


}