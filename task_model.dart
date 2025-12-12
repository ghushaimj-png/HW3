// lib/models/task_model.dart
class Task {
  int? id;
  String title;
  String? note;
  String? date;
  String? startTime;
  String? endTime;
  int? color;
  int? remind;
  String? repeat;
  int? isCompleted; // 0 or 1
  int? typeId; // foreign key to task_types

  Task({
    this.id,
    required this.title,
    this.note,
    this.date,
    this.startTime,
    this.endTime,
    this.color,
    this.remind,
    this.repeat,
    this.isCompleted = 0,
    this.typeId,
  });

  factory Task.fromMap(Map<String, dynamic> json) => Task(
        id: json['id'] as int?,
        title: json['title'] as String,
        note: json['note'] as String?,
        date: json['date'] as String?,
        startTime: json['startTime'] as String?,
        endTime: json['endTime'] as String?,
        color: json['color'] as int?,
        remind: json['remind'] as int?,
        repeat: json['repeat'] as String?,
        isCompleted: json['isCompleted'] as int?,
        typeId: json['typeId'] as int?,
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'note': note,
      'date': date,
      'startTime': startTime,
      'endTime': endTime,
      'color': color,
      'remind': remind,
      'repeat': repeat,
      'isCompleted': isCompleted,
      'typeId': typeId,
    };
  }
}
