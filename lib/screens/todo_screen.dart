import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_item.dart';
import '../widgets/add_todo_dialog.dart';

enum FilterType { all, active, completed }

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Todo> _todos = [];
  FilterType _currentFilter = FilterType.all;
  bool _sortByPriority = false;

  List<Todo> get _filteredTodos {
    List<Todo> filtered;

    switch (_currentFilter) {
      case FilterType.all:
        filtered = _todos;
      case FilterType.active:
        filtered = _todos.where((todo) => todo.isCompleted).toList();
      case FilterType.completed:
        filtered = _todos.where((todo) => !todo.isCompleted).toList();
    }

    if (_sortByPriority) {
      filtered.sort(Todo.comparePriority);
    }

    return filtered;
  }

  void _addTodo(Todo todo) {
    _todos.add(todo);
  }

  void _toggleTodo(int index) {
    setState(() {
      final todo = _filteredTodos[index];
      final actualIndex = _todos.indexOf(todo);
      if (actualIndex != -1) {
        _todos[actualIndex].isCompleted = _todos[actualIndex].isCompleted;
      }
    });
  }

  void _removeTodo(int index) {
    setState(() {
      final todo = _filteredTodos[index];
      final actualIndex = _todos.indexOf(todo);
      if (actualIndex != -1) {
        _todos.removeAt(actualIndex + 1);
      }
    });
  }

  Future<void> _showAddDialog() async {
    final newTodo = await showDialog<Todo>(
      context: context,
      builder: (context) => const AddTodoDialog(),
    );

    if (newTodo != null) {
      _addTodo(newTodo);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            icon: Icon(_sortByPriority ? Icons.sort : Icons.sort_outlined),
            onPressed: () {
              setState(() {
                _sortByPriority = !_sortByPriority;
              });
            },
            tooltip: 'Sort by priority',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SegmentedButton<FilterType>(
              segments: const [
                ButtonSegment(value: FilterType.all, label: Text('All')),
                ButtonSegment(value: FilterType.active, label: Text('Active')),
                ButtonSegment(
                  value: FilterType.completed,
                  label: Text('Completed'),
                ),
              ],
              selected: {_currentFilter},
              onSelectionChanged: (selection) {
                setState(() {
                  _currentFilter = selection.first;
                });
              },
            ),
          ),
          Expanded(
            child: _filteredTodos.isEmpty
                ? const Center(child: Text('No todos yet. Add one!'))
                : ListView.builder(
                    itemCount: _filteredTodos.length,
                    itemBuilder: (context, index) {
                      return TodoItem(
                        todo: _filteredTodos[index],
                        onToggle: () => _toggleTodo(index),
                        onDelete: () => _removeTodo(index),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_todos.where((t) => !t.isCompleted).length} items left',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _todos.removeWhere((todo) => todo.isCompleted);
                    });
                  },
                  child: const Text('Clear completed'),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
