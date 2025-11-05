import 'package:flutter/material.dart';
import 'package:sqflite_tutorial/models/task_model.dart';
import 'package:sqflite_tutorial/services/database_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final DatabaseService _databaseService = DatabaseService.instance;

  String? _task = null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _addTasksButton(),
      body: _tasksList(),
    );
  }

  Widget _addTasksButton(){
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text('Add Task'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  onChanged: (value){
                    setState(() {
                      _task = value;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter Task',
                  ),
                ),
                MaterialButton(
                  color: Colors.red,
                  child: Text('Done',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    if(_task == null || _task =='') return;
                    _databaseService.addTask(_task!);
                    setState(() {
                      _task = null;
                    });
                    Navigator.pop(context);
                  }
                )
              ],
            ),
          )
        );
      },
      child: Icon(Icons.add),
    );
  }

  Widget _tasksList(){
    return FutureBuilder(
      future: _databaseService.getTasks(),
      builder: (context, snapshot){
        return ListView.builder(
          itemCount: snapshot.data?.length,
          itemBuilder: (context, index) {
            TasksModel task = snapshot.data![index];
            return ListTile(
              onLongPress: (){
                _databaseService.deleteTask(task.id);
                setState(() {

                });
              },
             title: Text(task.content),
              trailing: Checkbox(
                value: task.status == 1,
                onChanged: (value){
                  _databaseService.updateTaskStatus(task.id, value == true ? 1 : 0);
                  setState(() {

                  });
                }
              ),
           );
          }
        );
      }
    );
  }
}
