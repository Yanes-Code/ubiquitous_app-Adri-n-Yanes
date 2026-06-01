import 'package:flutter/material.dart';

void main() {
  runApp(const MakeDisciplineApp());
}

class MakeDisciplineApp extends StatefulWidget {
  const MakeDisciplineApp({super.key});

  @override
  State<MakeDisciplineApp> createState() => _MakeDisciplineAppState();
}

class _MakeDisciplineAppState extends State<MakeDisciplineApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Make Discipline',
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: HomeScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: (value) {
          setState(() {
            _isDarkMode = value;
          });
        },
      ),
    );
  }
}

class Habit {
  String name;
  bool isDone;
  Habit({required this.name, this.isDone = false});
}

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Habit> _habits = [
    Habit(name: "Correr 30 minutos"),
    Habit(name: "Entrenar Fuerza / Gym"),
  ];

  final TextEditingController _textController = TextEditingController();

  void _addHabit() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        _habits.add(Habit(name: _textController.text));
        _textController.clear();
      });
      Navigator.of(context).pop();
    }
  }

  void _deleteHabit(int index) {
    setState(() {
      _habits.removeAt(index);
    });
  }

  void _toggleHabit(int index) {
    setState(() {
      _habits[index].isDone = !_habits[index].isDone;
    });
  }

  void _showAddHabitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nueva Disciplina'),
        content: TextField(
          controller: _textController,
          decoration: const InputDecoration(hintText: "Ej. Estirar 10 min"),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: _addHabit,
            child: const Text('Añadir'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎯 Make Discipline'),
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => widget.onThemeChanged(!widget.isDarkMode),
          )
        ],
      ),
      body: _habits.isEmpty
          ? const Center(
              child: Text(
                'No hay hábitos hoy.\n¡Añade uno para empezar!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _habits.length,
              itemBuilder: (context, index) {
                final habit = _habits[index];
                return ListTile(
                  leading: IconButton(
                    icon: Icon(
                      habit.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: habit.isDone ? Colors.green : Colors.grey,
                    ),
                    onPressed: () => _toggleHabit(index),
                  ),
                  title: Text(
                    habit.name,
                    style: TextStyle(
                      fontSize: 18,
                      decoration: habit.isDone ? TextDecoration.lineThrough : null,
                      color: habit.isDone ? Colors.grey : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => _deleteHabit(index),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddHabitDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}