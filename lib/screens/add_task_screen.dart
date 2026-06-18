import 'package:flutter/material.dart';

import '../services/task_service.dart';

class AddTaskScreen
    extends StatefulWidget {
  const AddTaskScreen({
    super.key,
  });

  @override
  State<AddTaskScreen> createState() =>
      _AddTaskScreenState();
}

class _AddTaskScreenState
    extends State<AddTaskScreen> {
  final controller =
      TextEditingController();

  String priority = "medium";

  Future<void> saveTask() async {
    if (controller.text.isEmpty) {
      return;
    }

    await TaskService.addTask(
      title: controller.text,
      priority: priority,
    );

    if (!mounted) return;

    Navigator.pop(context,true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text("New Task")),

      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: controller,

              decoration:
                  InputDecoration(
                hintText:
                    "Enter task",

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              value: priority,

              decoration:
                  InputDecoration(
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                          16),
                ),
              ),

              items: const [
                DropdownMenuItem(
                  value: "low",
                  child: Text("Low"),
                ),
                DropdownMenuItem(
                  value: "medium",
                  child: Text("Medium"),
                ),
                DropdownMenuItem(
                  value: "high",
                  child: Text("High"),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  priority = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: saveTask,

                child: const Text(
                  "Save Task",
                  
                ),
              ),
            )
            
          ],
          
        ),
      ),
    );
  }
}