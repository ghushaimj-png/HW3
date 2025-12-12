// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'views/home_screen.dart';
import 'controllers/task_controller.dart';
import 'utils/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TaskController>(
      create: (_) => TaskController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Todo Sqflite',
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
