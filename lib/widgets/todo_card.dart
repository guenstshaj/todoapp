import 'package:flutter/material.dart';
import '../models/tast.dart';

class TodoCard extends StatelessWidget {
  final Task task;
  final Function(bool?) onToggle;

  const TodoCard({
    super.key,
    required this.task,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(

      color: Color.fromRGBO(32, 31, 31, 1),
      child: CheckboxListTile(
        value: task.isCompleted,
        onChanged: onToggle,
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: task.isCompleted ? Colors.grey : Colors.white,
          ),
        ),
        subtitle: Text(task.time),
        secondary: const Icon(Icons.drag_handle),
      ),
    );
  }
}