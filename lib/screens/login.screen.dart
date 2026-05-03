import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final String correctEmail = "meca@gmail.com";
  final String correctPassword = "aguantemeca01";

  String stepText = "Mail:";
  String message = "Bienvenido, por favor verificar identidad para ingresar.";

  TextEditingController controller = TextEditingController();
  bool isEmailStep = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 30),

          Text(stepText, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: controller,
              obscureText: !isEmailStep,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              if (isEmailStep) {
                if (controller.text == correctEmail) {
                  controller.clear();
                  setState(() {
                    isEmailStep = false;
                    stepText = "Contraseña:";
                    message = "Ingrese contraseña";
                  });
                } else {
                  setState(() {
                    message = "Mail incorrecto";
                  });
                }
              } else {
                if (controller.text == correctPassword) {
                  context.go('/welcome');
                } else {
                  setState(() {
                    message = "Contraseña incorrecta";
                  });
                }
              }
            },
            child: const Text("Ingresar"),
          ),
        ],
      ),
    );
  }
}