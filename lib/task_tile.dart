import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onChanged;

  TaskTile({required this.task, this.onDelete, this.onTap, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isCompleted ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(task.description + (task.dueDate != null ? "\nDue: ${task.dueDate!.toLocal().toString().split(' ')[0]}" : "")),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(value: task.isCompleted, onChanged: onChanged),
          IconButton(icon: Icon(Icons.delete), onPressed: onDelete),
        ],
      ),
      onTap: onTap,
    );
  }
}
