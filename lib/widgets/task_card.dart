import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task/models/task_model.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onStart;
  final VoidCallback onComplete;
  final VoidCallback onEditDate;

  const TaskCard({
    super.key,
    required this.task,
    required this.onStart,
    required this.onComplete,
    required this.onEditDate,
  });

  // Helper to get color based on status
  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.started:
        return Colors.red.shade700;
      case TaskStatus.completed:
        return Colors.green.shade700;
      case TaskStatus.notStarted:
        return Colors.orange.shade700;
      default:
        return Colors.grey;
    }
  }

  // Helper to build status widget
  Widget _buildStatusWidget(BuildContext context) {
    final now = DateTime.now();
    final dueDate = task.startDate;
    final style = TextStyle(
      fontWeight: FontWeight.bold,
      color: _getStatusColor(task.status),
    );

    switch (task.status) {
      case TaskStatus.started:
        final difference = now.difference(task.startDate);
        final hours = difference.inHours;
        final minutes = difference.inMinutes % 60;
        return Text('Overdue - ${hours}h ${minutes}m', style: style);
      case TaskStatus.completed:
        return Text(
          'Completed: ${DateFormat('MMM d').format(task.completedDate!)}',
          style: style,
        );
      case TaskStatus.notStarted:
        final difference = dueDate.difference(now);
        if (difference.inDays == 0) return Text('Due Today', style: style);
        if (difference.inDays == 1) return Text('Due Tomorrow', style: style);
        return Text('Due in ${difference.inDays} days', style: style);
    }
  }

  // Helper to build the action button or text
  Widget _buildActionWidget(BuildContext context) {
    switch (task.status) {
      case TaskStatus.started:
        return _buildButton(
          icon: Icons.check_circle_outline,
          label: 'Mark as complete',
          onPressed: onComplete,
          color: Colors.green.shade700,
        );
      case TaskStatus.notStarted:
        return _buildButton(
          icon: Icons.play_circle_outline,
          label: 'Start Task',
          onPressed: onStart,
          color: Theme.of(context).primaryColor,
        );
      case TaskStatus.completed:
        return const SizedBox.shrink(); // Empty widget when completed
    }
  }

  // Reusable button builder for "Start" and "Complete"
  Widget _buildButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color, size: 20),
      label: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditable =
        task.status == TaskStatus.notStarted ||
        task.status == TaskStatus.started;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border(
          left: BorderSide(color: _getStatusColor(task.status), width: 5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                task.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF4A4A4A),
                ),
              ),
              _buildStatusWidget(context),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            task.description,
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
          if (task.priority == TaskPriority.high) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'High Priority',
                style: TextStyle(
                  color: Colors.red.shade800,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.assignedTo,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: isEditable ? onEditDate : null,
                    child: Row(
                      children: [
                        Text(
                          '${task.status == TaskStatus.completed ? 'Completed' : 'Started'}: ${DateFormat('MMM d').format(task.status == TaskStatus.completed ? task.completedDate! : task.startDate)}',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        if (task.status != TaskStatus.completed) ...[
                          const SizedBox(width: 4),
                          Icon(
                            Icons.edit,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              _buildActionWidget(context),
            ],
          ),
        ],
      ),
    );
  }
}
