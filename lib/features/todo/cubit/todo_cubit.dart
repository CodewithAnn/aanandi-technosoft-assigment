import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_manager_app/features/todo/cubit/todo_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/todo_model.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial()) {
    loadTodos();
  }

  List<Todo> _todos = [];

  Future<void> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? storedTodos = prefs.getStringList('todos');

    if (storedTodos != null) {
      _todos = storedTodos.map((e) => Todo.fromJson(e)).toList();

      _todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
    emit(TodoLoaded(List.from(_todos)));
  }

  Future<void> _saveTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> data = _todos.map((e) => e.toJson()).toList();
    await prefs.setStringList('todos', data);
    emit(TodoLoaded(List.from(_todos)));
  }

  // Create
  void addTodo(String title, String desc) {
    final newTodo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: desc,
      createdAt: DateTime.now(),
    );
    _todos.insert(0, newTodo);
    _saveTodos();
  }

  // Update
  void updateTodo(String id, String newTitle, String newDesc) {
    final index = _todos.indexWhere((element) => element.id == id);
    if (index != -1) {
      _todos[index] = _todos[index].copyWith(title: newTitle, description: newDesc);
      _saveTodos();
    }
  }

  // Toggle Complete
  void toggleComplete(String id) {
    final index = _todos.indexWhere((element) => element.id == id);
    if (index != -1) {
      _todos[index] = _todos[index].copyWith(isCompleted: !_todos[index].isCompleted);
      _saveTodos();
    }
  }

  // Delete
  void deleteTodo(String id) {
    _todos.removeWhere((element) => element.id == id);
    _saveTodos();
  }
}
