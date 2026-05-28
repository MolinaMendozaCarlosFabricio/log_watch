import 'package:flutter/material.dart';

import 'register_button.dart';

class RegisterForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  final bool isLoading;

  final VoidCallback onRegister;

  const RegisterForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        TextField(
          controller: emailController,
          keyboardType:
          TextInputType.emailAddress,

          decoration: const InputDecoration(
            labelText: 'Correo',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 16),

        TextField(
          controller: passwordController,
          obscureText: true,

          decoration: const InputDecoration(
            labelText: 'Contraseña',
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 24),

        RegisterButton(
          isLoading: isLoading,
          onPressed: onRegister,
        ),
      ],
    );
  }
}