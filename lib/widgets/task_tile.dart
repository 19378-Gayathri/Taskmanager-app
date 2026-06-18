import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final Map task;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onTap,
    required this.onDelete,
  });

  Color priorityColor() {
    switch (task["priority"]) {
      case "high":
        return Colors.red;

      case "medium":
        return Colors.orange;

      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    final completed =
        task["completed"] ?? false;

    return Container(
      margin:
          const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Theme.of(context)
            .cardColor,

        borderRadius:
            BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
              0.04,
            ),
            blurRadius: 10,
          )
        ],
      ),

      child: ListTile(
        leading: Checkbox(
          value: completed,
          onChanged: (_) => onTap(),
        ),
title: Text(
  task["title"] ?? "",

  style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,

    decoration: (task["completed"] ?? false)
        ? TextDecoration.lineThrough
        : TextDecoration.none,

    color: (task["completed"] ?? false)
        ? Colors.grey
        : Colors.black,
  ),
),

        subtitle: Row(
          children: [
            Container(
              width: 10,
              height: 10,

              decoration:
                  BoxDecoration(
                color:
                    priorityColor(),
                shape:
                    BoxShape.circle,
              ),
            ),

            const SizedBox(width: 6),

            Text(
              task["priority"]
                  .toString()
                  .toUpperCase(),
            ),
          ],
        ),

        trailing: IconButton(
          icon: const Icon(
            Icons.delete_outline,
          ),

          onPressed: onDelete,
        ),
      ),
    );
  }
}