import 'package:flutter/material.dart';

class UserError extends StatelessWidget {
  const UserError({super.key});

  @override
     Widget build(BuildContext context) {
      return Container(
        padding: const EdgeInsets.all(12),
        height: 250,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 11, 142, 212),
          border: Border.all(color: const Color.fromARGB(255, 255, 254, 254)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Center(
          child:Text("❌ Error cargando usuario", style: 
          TextStyle(color: Color.fromARGB(255, 255, 255, 255))),
        ),
      );
  }
}
