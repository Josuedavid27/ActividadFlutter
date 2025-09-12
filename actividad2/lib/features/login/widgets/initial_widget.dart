import 'package:actividad2/features/login/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InitialWidget extends StatelessWidget {
  final TextEditingController cedulaController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();

  InitialWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFF101820), // Fondo oscuro
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Icono o logo decorativo
              CircleAvatar(
                radius: 60,
                backgroundColor: const Color(0xFF00B4D8),
                child: const Icon(Icons.person_pin, size: 80, color: Color(0xFF101820)),
              ),

              const SizedBox(height: 30),

              // === Caja completa para formulario ===
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8,
                shadowColor: Colors.black54,
                color: const Color(0xFF1A2636),
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text(
                        "Crea tu cuenta",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Ingresa tus datos para continuar",
                        style: TextStyle(color: Color(0xFF00B4D8)),
                      ),
                      const SizedBox(height: 32),

                      // Campo Cédula
                      _buildInput(
                        controller: cedulaController,
                        label: "Cédula", 
                        icon: Icons.badge,
                        isNumber: true,
                      ),
                      const SizedBox(height: 20),

                      // Campo Nombre
                      _buildInput(
                        controller: nombreController,
                        label: "Nombre",
                        icon: Icons.person,
                      ),
                      const SizedBox(height: 32),

                      // Botón principal
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            final cedulaText = cedulaController.text.trim();
                            final nombre = nombreController.text.trim();

                            if (cedulaText.isEmpty || nombre.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Todos los campos son obligatorios')),
                              );
                              return;
                            }

                            if (cedulaText.length < 8 || nombre.length < 3) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Por favor ingrese datos válidos")),
                              );
                              return;
                            }

                            final cedula = int.tryParse(cedulaText) ?? 0;
                            context.read<LoginBloc>().add(
                                CreateUserEvent(cedula: cedula, nombre: nombre));
                          },
                          child: const Text(
                            "Crear Usuario",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumber = false,
  }) {
    return TextField(
      maxLength: isNumber ? 10 : null,
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Color(0xFF00B4D8)),
        labelText: label,
        filled: true,
        fillColor: const Color(0xFF1A2636),
        counterText: "",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
