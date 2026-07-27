import 'package:flutter/material.dart';
import 'package:todo_list_appflutter/data/db_helper.dart';

class TodoPage extends StatefulWidget{
  const TodoPage({super.key});

  @override
  State <TodoPage>createState() {
    return _TodoPage();
  }

}

class _TodoPage extends State<TodoPage>{


  //Creattionde la variable 

  List<Map< String ,dynamic>>_todos=[
    {
    "task" : "Finir les cours "
  }
  ];

  final controller =TextEditingController();

  void _addTodo()async{
    if(controller.text.isNotEmpty){
      await DbHelper.insertTask(controller.text);
      controller.clear();
      fetchTodos();
    }
  }

  void fetchTodos()async{
    final data = await DbHelper.getList();

    setState(() {
      _todos=data;
    });
  }

  void _updateTodo(int id , int done)async{
    DbHelper.updateTask(id, done==0 ? 1 :0);
    fetchTodos();
  }

  //Suppresion 
   void _deleteTodo (int id ) async{
    await DbHelper.delete(id);
    fetchTodos();

   }

 @override
  void initState() {
    super.initState();
    fetchTodos();
  }


  @override
  Widget build (BuildContext build){
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo List Sqlite"),
        centerTitle: true,
        elevation: 12,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsGeometry.all(8),
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Ajouter une tache",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: (){
                      _addTodo();
                    },
                    icon: Icon(Icons.add),
                  )
                ),
              ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _todos.length,
                  itemBuilder: (context,index){
                    return ListTile(
                      onLongPress: (){
                        _deleteTodo(_todos[index]["id"]);
                      },
                      title: Text(
                        _todos[index]['task'],
                        style: TextStyle(
                          decoration: _todos[index]["done"]==1 ? 
                          TextDecoration.lineThrough : 
                          TextDecoration.none
                        )
                        ),
                      trailing: Checkbox(
                        value: _todos[index]['done']==1, 
                      onChanged: (value){
                        _updateTodo(_todos[index]['id'], _todos[index]['done']);
                      }
                      ),
                    );
                  },
                ),
              )
          ],
        ),
      )
    );
  }

}