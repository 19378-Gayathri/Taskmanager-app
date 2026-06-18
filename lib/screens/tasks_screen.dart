import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../widgets/task_tile.dart';

class TasksScreen
    extends StatefulWidget {
  const TasksScreen({
    super.key,
  });

  @override
  State<TasksScreen> createState() =>
      _TasksScreenState();
}

class _TasksScreenState
    extends State<TasksScreen> {
  final box = Hive.box("tasks");

  String filter = "all";

  @override
  Widget build(BuildContext context) {
    List tasks =
        box.values.toList();

    if (filter == "active") {
      tasks = tasks
          .where(
            (task) =>
                task["completed"] ==
                false,
          )
          .toList();
    }

    if (filter ==
        "completed") {
      tasks = tasks
          .where(
            (task) =>
                task["completed"] ==
                true,
          )
          .toList();
    }

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Tasks"),
      ),

      body: Column(
        children: [
          const SizedBox(
            height: 10,
          ),

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceEvenly,

            children: [
              FilterChip(
                label:
                    const Text("All"),

                selected:
                    filter ==
                        "all",

                onSelected: (_) {
                  setState(() {
                    filter =
                        "all";
                  });
                },
              ),

              FilterChip(
                label:
                    const Text(
                        "Active"),

                selected:
                    filter ==
                        "active",

                onSelected: (_) {
                  setState(() {
                    filter =
                        "active";
                  });
                },
              ),

              FilterChip(
                label:
                    const Text(
                        "Done"),

                selected:
                    filter ==
                        "completed",

                onSelected: (_) {
                  setState(() {
                    filter =
                        "completed";
                  });
                },
              ),
            ],
          ),

          Expanded(
            child:
                ListView.builder(
              itemCount:
                  tasks.length,

              itemBuilder:
                  (context,
                      index) {
                return TaskTile(
                  task: Map<
                      String,
                      dynamic>.from(
                    tasks[index],
                  ),

                  onTap: () {
                    setState(
                        () {});
                  },

                  onDelete: () async {
                    await box
                        .deleteAt(
                            index);

                    setState(
                        () {});
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
