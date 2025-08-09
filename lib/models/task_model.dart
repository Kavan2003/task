import 'package:flutter/material.dart';

// Using an enum for type-safe status management is better than using strings.
enum TaskStatus { notStarted, started, completed }

enum TaskPriority { high, normal }

class Task {
  final String id;
  final String title;
  final String description;
  final String assignedTo;
  final TaskStatus status;
  final TaskPriority? priority;
  final DateTime startDate;
  final DateTime? completedDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.assignedTo,
    required this.status,
    this.priority,
    required this.startDate,
    this.completedDate,
  });

  // copyWith allows for creating a new instance with updated fields,
  // which is a best practice for immutable state management.
  Task copyWith({
    TaskStatus? status,
    DateTime? startDate,
    DateTime? completedDate,
  }) {
    return Task(
      id: id,
      title: title,
      description: description,
      assignedTo: assignedTo,
      status: status ?? this.status,
      priority: priority,
      startDate: startDate ?? this.startDate,
      completedDate: completedDate ?? this.completedDate,
    );
  }
}
