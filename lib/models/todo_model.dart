import 'package:equatable/equatable.dart';

class TodoModel extends Equatable {
  final String id;
  final String title;
  final String text;
  final DateTime createdAt;
  final bool isCompleted;
  final DateTime? completedAt;

  const TodoModel({
    required this.id,
    required this.title,
    required this.text,
    required this.createdAt,
    this.isCompleted = false,
    this.completedAt,
  });

  TodoModel copyWith({
    String? id,
    String? title,
    String? text,
    DateTime? createdAt,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [id, title, text, createdAt, isCompleted, completedAt];
}