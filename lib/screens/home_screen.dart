import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../widgets/todo_list_item.dart';
import '../widgets/add_todo_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TodoModel> todos = [];

  void _addTodo(TodoModel todo) {
    setState(() {
      todos.add(todo);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Todo "${todo.title}" добавлен')),
    );
  }

  void _updateTodo(TodoModel updatedTodo) {
    setState(() {
      final index = todos.indexWhere((todo) => todo.id == updatedTodo.id);
      if (index != -1) {
        todos[index] = updatedTodo;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Todo "${updatedTodo.title}" обновлен')),
    );
  }

  void _deleteTodo(String id) {
    final todo = todos.firstWhere((todo) => todo.id == id);
    setState(() {
      todos.removeWhere((todo) => todo.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Todo "${todo.title}" удален')),
    );
  }

  void _toggleTodoStatus(TodoModel todo) {
    setState(() {
      final index = todos.indexWhere((t) => t.id == todo.id);
      if (index != -1) {
        todos[index] = todo.copyWith(
          isCompleted: !todo.isCompleted,
          completedAt: !todo.isCompleted ? DateTime.now() : null,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final incompleteTodos = todos.where((todo) => !todo.isCompleted).toList();
    final completedTodos = todos.where((todo) => todo.isCompleted).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои задачи'),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: todos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.checklist,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Нет задач',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Нажмите кнопку + чтобы добавить задачу',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (incompleteTodos.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'Активные задачи',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  ...incompleteTodos.map((todo) => TodoListItem(
                        todo: todo,
                        onToggle: () => _toggleTodoStatus(todo),
                        onEdit: () => _showEditModal(context, todo),
                        onDelete: () => _deleteTodo(todo.id),
                      )),
                ],
                if (completedTodos.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'Выполненные задачи',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  ...completedTodos.map((todo) => TodoListItem(
                        todo: todo,
                        onToggle: () => _toggleTodoStatus(todo),
                        onEdit: () => _showEditModal(context, todo),
                        onDelete: () => _deleteTodo(todo.id),
                      )),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddModal(context),
        child: const Icon(Icons.add),
        tooltip: 'Добавить задачу',
      ),
    );
  }

  void _showAddModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => AddTodoDialog(
        onSave: (todo) {
          _addTodo(todo);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showEditModal(BuildContext context, TodoModel todo) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => AddTodoDialog(
        todoToEdit: todo,
        onSave: (updatedTodo) {
          _updateTodo(updatedTodo);
          Navigator.pop(context);
        },
      ),
    );
  }
}