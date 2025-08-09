import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task/models/task_model.dart';
import 'package:task/widgets/task_card.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  // Initializing with mock data that mirrors the UI screenshot.
  late List<Task> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = [
      Task(
        id: '1043',
        title: 'Order-1043',
        description: 'Arrange Pickup',
        assignedTo: 'Sandhya',
        status: TaskStatus.started,
        priority: TaskPriority.high,
        startDate: DateTime(2025, 8, 10),
      ),
      Task(
        id: '2559',
        title: 'Entity-2559',
        description: 'Adhoc Task',
        assignedTo: 'Arman',
        status: TaskStatus.started,
        startDate: DateTime(2025, 8, 12),
      ),
      Task(
        id: '1020',
        title: 'Order-1020',
        description: 'Collect Payment',
        assignedTo: 'Sandhya',
        status: TaskStatus.started,
        priority: TaskPriority.high,
        startDate: DateTime(2025, 8, 15),
      ),
      Task(
        id: '194',
        title: 'Order-194',
        description: 'Arrange Delivery',
        assignedTo: 'Prashant',
        status: TaskStatus.completed,
        startDate: DateTime(2025, 8, 20),
        completedDate: DateTime(2025, 8, 21),
      ),
      Task(
        id: '2184',
        title: 'Entity-2184',
        description: 'Share Company Profile',
        assignedTo: 'Asif Khan K',
        status: TaskStatus.completed,
        startDate: DateTime(2025, 8, 22),
        completedDate: DateTime(2025, 8, 23),
      ),
      Task(
        id: '472',
        title: 'Entity-472',
        description: 'Add Followup',
        assignedTo: 'Avik',
        status: TaskStatus.completed,
        startDate: DateTime(2025, 8, 25),
        completedDate: DateTime(2025, 8, 26),
      ),
      Task(
        id: '3563',
        title: 'Enquiry-3563',
        description: 'Convert Enquiry',
        assignedTo: 'Prashant',
        status: TaskStatus.notStarted,
        startDate: DateTime(2025, 8, 28),
      ),
      Task(
        id: '176',
        title: 'Order-176',
        description: 'Arrange Pickup',
        assignedTo: 'Prashant',
        status: TaskStatus.notStarted,
        priority: TaskPriority.high,
        startDate: DateTime(2025, 9, 1),
      ),
    ];
  }

  void _updateTask(int index, Task updatedTask) {
    setState(() {
      _tasks[index] = updatedTask;
    });
  }

  void _startTask(int index) {
    final task = _tasks[index];
    _updateTask(
      index,
      task.copyWith(status: TaskStatus.started, startDate: DateTime.now()),
    );
  }

  void _markAsComplete(int index) {
    final task = _tasks[index];
    _updateTask(
      index,
      task.copyWith(
        status: TaskStatus.completed,
        completedDate: DateTime.now(),
      ),
    );
  }

  Future<void> _editDate(int index) async {
    final task = _tasks[index];
    final newDate = await showDatePicker(
      context: context,
      initialDate: task.startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (newDate != null) {
      _updateTask(index, task.copyWith(startDate: newDate));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
        backgroundColor: Colors.white,
        elevation: 1.0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return TaskCard(
            task: task,
            onStart: () => _startTask(index),
            onComplete: () => _markAsComplete(index),
            onEditDate: () => _editDate(index),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 12),
      ),
    );
  }
}
