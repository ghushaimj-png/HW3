// lib/views/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/task_controller.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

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
    return Consumer<TaskController>(
      builder: (context, controller, _) {
        if (controller.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const Text("قائمة المهام")),
          body: RefreshIndicator(
            onRefresh: () => controller.loadAll(),
            child: controller.tasks.isEmpty
                ? ListView(
                    children: const [
                      SizedBox(height: 200),
                      Center(child: Text("لا توجد مهام بعد")),
                    ],
                  )
                : ListView.builder(
                    itemCount: controller.tasks.length,
                    itemBuilder: (context, index) {
                      final t = controller.tasks[index];
                      final typeName =
                          _getTypeName(controller.types, t.typeId);
                      return TaskTile(
                        task: t,
                        typeName: typeName,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TaskDetailScreen(task: t),
                            ),
                          );
                          controller.loadAll();
                        },
                        onDelete: () async {
                          if (t.id != null) await controller.deleteTask(t.id!);
                        },
                        onToggleComplete: () async {
                          await controller.toggleComplete(t);
                        },
                      );
                    },
                  ),
          ),
          floatingActionButton: FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddTaskScreen()),
              );
              controller.loadAll();
            },
          ),
        );
      },
    );
  }
}
