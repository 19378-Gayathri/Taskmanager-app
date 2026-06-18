import 'package:hive/hive.dart';

class TaskService {
  static final Box box = Hive.box('tasks');

  static List<Map<String, dynamic>> getTasks() {
    return box.keys.map((key) {
      final task =
          Map<String, dynamic>.from(
        box.get(key),
      );

      task['key'] = key;

      return task;
    }).toList();
  }

  static Future<void> addTask({
    required String title,
    required String priority,
  }) async {
    await box.add({
      "title": title,
      "priority": priority,
      "completed": false,
      "createdAt":
          DateTime.now().toString(),
    });
  }

  static Future<void> toggleTask(
      dynamic key) async {
    final task =
        Map<String, dynamic>.from(
      box.get(key),
    );

    task["completed"] =
        !(task["completed"] ?? false);

    await box.put(key, task);
  }

  static Future<void> deleteTask(
      dynamic key) async {
    await box.delete(key);
  }
}