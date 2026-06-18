import 'package:flutter/material.dart';
import '../theme/tide_theme.dart';

class TaskModel {
  String id;

  String title;

  String priority;

  bool completed;

  TaskModel({
    required this.id,
    required this.title,
    required this.priority,
    required this.completed,
  });

  Color get priorityColor {
    switch (priority) {
      case "high":
        return TideColors.high;

      case "low":
        return TideColors.low;

      default:
        return TideColors.medium;
    }
  }

  factory TaskModel.fromMap(
    String id,
    Map<String, dynamic> data,
  ) {
    return TaskModel(
      id: id,
      title: data["title"],
      priority: data["priority"],
      completed: data["completed"],
    );
  }
}