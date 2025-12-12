// lib/controllers/task_controller.dart
import 'package:flutter/foundation.dart';
import '../db/db_helper.dart';
import '../models/task_model.dart';

class TaskController extends ChangeNotifier {
  final DBHelper db = DBHelper.instance;

  List<Task> tasks = [];
  List<Map<String, dynamic>> types = [];

  bool isLoading = false;

  TaskController() {
    loadAll();
  }

  Future<void> loadAll() async {
    isLoading = true;
    notifyListeners();
    await loadTypes();
    await loadTasks();
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadTasks() async {
    tasks = await db.getTasks();
    notifyListeners();
  }

  Future<void> loadTypes() async {
    types = await db.getTaskTypes();
    notifyListeners();
  }

  Future<void> addType(String name) async {
    if (name.trim().isEmpty) return;
    await db.insertTaskType(name.trim());
    await loadTypes();
  }

  Future<void> addTask(Task task) async {
    await db.insertTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await db.deleteTask(id);
    await loadTasks();
  }

  Future<void> toggleComplete(Task task) async {
    final newVal = (task.isCompleted == 1) ? 0 : 1;
    await db.updateTaskCompletion(task.id ?? 0, newVal);
    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await db.updateTask(task);
    await loadTasks();
  }
}
