import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../widgets/task_tile.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Box box = Hive.box('tasks');
  final TextEditingController searchController = TextEditingController();

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    final allTasks = box.keys.map((key) {
      final task = Map<String, dynamic>.from(box.get(key));
      task['key'] = key;
      return task;
    }).toList();

    final filteredTasks = searchText.trim().isEmpty
        ? allTasks
        : allTasks.where((task) {
            final title = (task['title'] ?? '').toString().toLowerCase();
            return title.contains(searchText.trim().toLowerCase());
          }).toList();

    final activeTasks =
        filteredTasks.where((task) => task['completed'] == false).toList();

    final completedTasks =
        filteredTasks.where((task) => task['completed'] == true).toList();

    final remaining =
        allTasks.where((task) => task['completed'] == false).length;

    final completed = allTasks.length - remaining;

    final progress =
        allTasks.isEmpty ? 0.0 : completed / allTasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tide"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );

          if (result == true) {
            setState(() {});
          }
        },
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            // HEADER
            const Text(
              "Good Morning 👋",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              DateTime.now().toString().substring(0, 10),
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 20),

            // PROGRESS CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff4A90E2),
                    Color(0xff6FCF97),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Today's Progress",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    "$remaining Tasks Left",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.white24,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "${(progress * 100).toInt()}% Completed",
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // STATS CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _stat("Total", allTasks.length),
                  _stat("Pending", remaining),
                  _stat("Done", completed),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // SEARCH
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search tasks",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // ACTIVE TASKS
            const Text(
              "Active Tasks",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            if (activeTasks.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("No Active Tasks"),
                ),
              )
            else
              ...activeTasks.map(
                (task) => TaskTile(
                  task: task,
                  onTap: () async {
                    task["completed"] =
                        !(task["completed"] ?? false);

                    await box.put(task["key"], task);
                    setState(() {});
                  },
                  onDelete: () async {
                    await box.delete(task['key']);
                    setState(() {});
                  },
                ),
              ),

            const SizedBox(height: 25),

            // COMPLETED TASKS
            const Text(
              "Completed",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            if (completedTasks.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("No Completed Tasks"),
                ),
              )
            else
              ...completedTasks.map(
                (task) => TaskTile(
                  task: task,
                  onTap: () async {
                    task['completed'] = false;
                    await box.put(task['key'], task);
                    setState(() {});
                  },
                  onDelete: () async {
                    await box.delete(task['key']);
                    setState(() {});
                  },
                ),
              ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _stat(String label, int value) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label),
      ],
    );
  }
}