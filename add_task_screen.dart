// lib/views/add_task_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/task_controller.dart';
import '../models/task_model.dart';
import '../widgets/input_field.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({Key? key}) : super(key: key);

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _title = TextEditingController();
  final TextEditingController _note = TextEditingController();
  final TextEditingController _date = TextEditingController();
  final TextEditingController _startTime = TextEditingController();
  final TextEditingController _endTime = TextEditingController();

  int? _selectedType;

  @override
  void initState() {
    super.initState();
    // types loaded by controller already
  }

  Future<void> _showAddTypeDialog(TaskController ctrl) async {
    final TextEditingController _typeCtrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("إضافة نوع جديد"),
        content: TextField(
          controller: _typeCtrl,
          decoration: const InputDecoration(hintText: "اسم النوع"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () async {
              if (_typeCtrl.text.trim().isEmpty) return;
              await ctrl.addType(_typeCtrl.text.trim());
              Navigator.pop(context);
              // set newly added as selected (the latest type is first due to orderBy id DESC)
              final list = ctrl.types;
              if (list.isNotEmpty) {
                setState(() {
                  _selectedType = list.first['id'] as int?;
                });
              }
            },
            child: const Text("حفظ"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<TaskController>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("إضافة مهمة")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              InputField(
                title: "العنوان",
                hint: "أدخل عنوان المهمة",
                controller: _title,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return "العنوان مطلوب";
                  }
                  return null;
                },
              ),
              InputField(
                title: "ملاحظة",
                hint: "ملاحظة (اختياري)",
                controller: _note,
              ),
              InputField(
                title: "تاريخ",
                hint: "yyyy-mm-dd",
                controller: _date,
              ),
              Row(
                children: [
                  Expanded(
                    child: InputField(
                      title: "وقت البداية",
                      hint: "مثال: 09:00",
                      controller: _startTime,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InputField(
                      title: "وقت النهاية",
                      hint: "مثال: 10:00",
                      controller: _endTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      decoration: const InputDecoration(labelText: "نوع المهمة"),
                      value: _selectedType,
                      items: ctrl.types.map((t) {
                        return DropdownMenuItem<int>(
                          value: t['id'] as int,
                          child: Text(t['name'] as String),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          _selectedType = val;
                        });
                      },
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => _showAddTypeDialog(ctrl),
                  )
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  final newTask = Task(
                    title: _title.text.trim(),
                    note: _note.text.trim(),
                    date: _date.text.trim(),
                    startTime: _startTime.text.trim(),
                    endTime: _endTime.text.trim(),
                    color: 0,
                    remind: 0,
                    repeat: '',
                    isCompleted: 0,
                    typeId: _selectedType,
                  );
                  await ctrl.addTask(newTask);
                  Navigator.pop(context);
                },
                child: const Text("حفظ المهمة"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
