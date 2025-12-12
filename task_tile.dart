// lib/widgets/task_tile.dart
import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;
  final VoidCallback? onToggleComplete;
  final String? typeName;

  const TaskTile({
    Key? key,
    required this.task,
    this.onTap,
    this.onDelete,
    this.onToggleComplete,
    this.typeName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final completed = task.isCompleted == 1;
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: IconButton(
          icon: Icon(
            completed ? Icons.check_box : Icons.check_box_outline_blank,
          ),
          onPressed: onToggleComplete,
        ),
        title: Text(
          task.title,
          style: TextStyle(
              decoration: completed ? TextDecoration.lineThrough : null),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (task.note != null && task.note!.isNotEmpty) Text(task.note!),
            if (typeName != null) Text("النوع: $typeName"),
            if (task.date != null) Text("تاريخ: ${task.date}"),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
