import 'package:flutter/material.dart';

// Importar widgets de usuario
import 'widgets/user/user_initial.dart';
import 'widgets/user/user_loading.dart';
import 'widgets/user/user_success.dart';
import 'widgets/user/user_error.dart';

// Importar widgets de tareas
import 'widgets/tasks/task_initial.dart';
import 'widgets/tasks/task_loading.dart';
import 'widgets/tasks/task_success.dart';
import 'widgets/tasks/task_error.dart';

enum ViewState { initial, loading, error, success }

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ViewState userState = ViewState.initial;
  ViewState taskState = ViewState.initial;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Actividad en Clase 29AG",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _sectionTitle("Usuario"),
            _buildCard(_buildUserContainer()),

            const SizedBox(height: 20),

            _sectionTitle("Tareas"),
            _buildCard(_buildTaskContainer()),
          ],
        ),
      ),
      floatingActionButton: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FloatingActionButton(
          onPressed: () {
            setState(() {
              // Cambiar estados para probar
              userState = ViewState.values[(userState.index + 1) % ViewState.values.length];
              taskState = ViewState.values[(taskState.index + 1) % ViewState.values.length];
            });
          },
          backgroundColor: Colors.transparent, // Fondo transparente porque usamos gradient
          elevation: 0,
          child: const Icon(Icons.refresh, size: 28, color: Colors.white),
        ),
      ),
    );
  }

  /// 🔹 Título de cada sección
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  /// 🔹 Contenedor con estilo (sombra, bordes redondeados)
  Widget _buildCard(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }

  Widget _buildUserContainer() {
    switch (userState) {
      case ViewState.initial:
        return const UserInitial();
      case ViewState.loading:
        return const UserLoading();
      case ViewState.success:
        return const UserSuccess();
      case ViewState.error:
        return const UserError();
    }
  }

  Widget _buildTaskContainer() {
    switch (taskState) {
      case ViewState.initial:
        return const TaskInitial();
      case ViewState.loading:
        return const TaskLoading();
      case ViewState.success:
        return const TaskSuccess();
      case ViewState.error:
        return const TaskError();
    }
  }
}
