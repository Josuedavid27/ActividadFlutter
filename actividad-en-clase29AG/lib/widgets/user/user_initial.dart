import 'package:flutter/material.dart';

class UserInitial extends StatelessWidget {
  const UserInitial({super.key});

  @override
    Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 125, 192, 228),
        border: Border.all(color: Colors.black54),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child:Text("👤 Estado inicial del usuario", 
        style: TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
      ),
    );
  }
}