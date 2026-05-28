import 'package:flutter/material.dart';

import 'auth_text_field.dart';
import 'login_button.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  final bool isLoading;

  final VoidCallback onLogin;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.stretch,

      children: [

        AuthTextField(
          controller: emailController,
          label: 'Correo',

          keyboardType: TextInputType.emailAddress,
        ),

        const SizedBox(height: 16),

        AuthTextField(
          controller: passwordController,
          label: 'Contraseña',
          obscureText: true,
        ),

        const SizedBox(height: 24),

        LoginButton(
          isLoading: isLoading,
          onPressed: onLogin,
        ),
      ],
    );
  }
}