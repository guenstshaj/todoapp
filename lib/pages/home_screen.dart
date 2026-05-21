import 'package:flutter/material.dart';
import 'package:todoapp/widgets/todo_card.dart';

import '../models/tast.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Déclaration de la liste de tâches
  late List<Task> _tasks;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _tasks = [
      Task(title: "Do exercise", time: "6:00 am", isCompleted: false),
      Task(title: "Buy vegetables", time: "8:00 am", isCompleted: false),
      Task(title: "Make veg salad", time: "10:00 am", isCompleted: false),
      Task(title: "Go to shopping", time: "11:00 am", isCompleted: false),
      Task(title: "Pay bills", time: "2:00 pm", isCompleted: false),
      Task(title: "Go to walking", time: "6:00 pm", isCompleted: false),
      Task(title: "Check email", time: "7:00 pm", isCompleted: false),
      Task(title: "Go to exercise", time: "7:00 pm", isCompleted: false),
      Task(title: "Play football in the center", time: "7:00 pm", isCompleted: false),
    ];
  }

  // Fonction pour mettre à jour l'état d'une tâche
  void _toggleTaskStatus(int index, bool? newValue) {
    setState(() {

        _tasks[index].isCompleted = newValue ?? false;

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,
        title: Text("Todo List"),
        leading: Icon(Icons.arrow_back_ios),
        actions: [Icon(Icons.more_vert_outlined)],
      ),

      body: Container(
        padding: EdgeInsets.fromLTRB(30, 40, 30, 30),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color.fromRGBO(21, 21, 21, 1)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Today", style: Theme.of(context).textTheme.bodyLarge),
            Text("March 4.2010", style: Theme.of(context).textTheme.bodySmall),

            const SizedBox(height: 20,),
            Expanded(child: ListView.builder(
              itemCount: _tasks.length,
                itemBuilder: (context, index){
                  final task = _tasks[index];
                  return TodoCard(task: task, onToggle: (newValue) => _toggleTaskStatus(index, newValue));
                }
                )
            )
          ],
        ),
      ),
    );
  }
}
