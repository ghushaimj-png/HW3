// lib/views/task_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../controllers/task_controller.dart';

class TaskDetailScreen extends StatelessWidget {
  final Task task;
  const TaskDetailScreen({Key? key, required this.task}) : super(key: key);

  String _getTypeName(List<Map<String, dynamic>> types, int? id) {
    if (id == null) return "بدون نوع";
    final t = types.firstWhere(
      (e) => e['id'] == id,
      orElse: () => {},
    );
    return t.isNotEmpty ? t['name'] as String : "غير معروف";
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<TaskController>(context);
    final typeName = _getTypeName(ctrl.types, task.typeId);

    return Scaffold(
      appBar: AppBar(title: const Text("تفاصيل المهمة")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("العنوان: ${task.title}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            if (task.note != null && task.note!.isNotEmpty)
              Text("الملاحظة: ${task.note}"),
            const SizedBox(height: 8),
            Text("النوع: $typeName"),
            const SizedBox(height: 8),
            if (task.date != null) Text("التاريخ: ${task.date}"),
            const SizedBox(height: 8),
            if (task.startTime != null) Text("من: ${task.startTime}"),
            if (task.endTime != null) Text("إلى: ${task.endTime}"),
            const SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                    onPressed: () async {
                      await ctrl.toggleComplete(task);
                      Navigator.pop(context);
                    },
                    child: Text(task.isCompleted == 1 ? "وضع غير مكتملة" : "وضع مكتملة")),
                const SizedBox(width: 12),
                ElevatedButton(
                    onPressed: () async {
                      if (task.id != null) {
                        await ctrl.deleteTask(task.id!);
                        Navigator.pop(context);
                      }
                    },
                    child: const Text("حذف المهمة")),
              ],
            )
          ],
        ),
      ),
    );
  }
}
