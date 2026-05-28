import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/register_provider.dart';
import '../widgets/register_form.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({
    super.key,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  late final TextEditingController emailController;

  late final TextEditingController passwordController;

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();

    emailController = TextEditingController();

    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<RegisterProvider>();

    final state = provider.uiState;

    WidgetsBinding.instance.addPostFrameCallback((_) {

      if (state.error != null && !state.isSuccess) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
            Text(state.error!),
          ),
        );
      }

      if (state.isSuccess) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Registro exitoso',
            ),
          ),
        );
      }
    });

    final colorScheme =
        Theme.of(context).colorScheme;

    return Scaffold(

      body: SafeArea(

        child: Center(

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(24),

            child: ConstrainedBox(

              constraints:
              const BoxConstraints(
                maxWidth: 400,
              ),

              child: Column(

                mainAxisSize:
                MainAxisSize.min,

                crossAxisAlignment:
                CrossAxisAlignment.stretch,

                children: [

                  const SizedBox(height: 32),

                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge
                            ?.copyWith(
                          fontWeight:
                          FontWeight.bold,
                        ),
                        children: [

                          TextSpan(
                            text: 'log',
                            style: TextStyle(
                              color: colorScheme.primary,
                            ),
                          ),

                          TextSpan(
                            text: '-watch',
                            style: TextStyle(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Crea una nueva cuenta',
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),

                  const SizedBox(height: 48),

                  TextField(
                    controller: emailController,

                    keyboardType:
                    TextInputType.emailAddress,

                    decoration: const InputDecoration(
                      labelText: 'Correo electrónico',

                      prefixIcon: Icon(
                        Icons.email_outlined,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller:
                    passwordController,

                    obscureText:
                    _obscurePassword,

                    decoration: InputDecoration(
                      labelText: 'Contraseña',

                      prefixIcon: const Icon(
                        Icons.lock_outline,
                      ),

                      suffixIcon: IconButton(
                        onPressed: () {

                          setState(() {

                            _obscurePassword =
                            !_obscurePassword;
                          });
                        },

                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  SizedBox(

                    height: 52,

                    child: FilledButton(

                      onPressed:
                      state.isLoading
                          ? null
                          : () {

                        provider.register(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );
                      },

                      child:
                      state.isLoading
                          ? const SizedBox(
                        width: 24,
                        height: 24,
                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                          : const Text(
                        'Crear cuenta',
                      ),
                    ),
                  ),

                  if (state.error != null) ...[

                    const SizedBox(height: 16),

                    Text(
                      state.error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colorScheme.error,
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),

                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [

                      const Text(
                        '¿Ya tienes cuenta?',
                      ),

                      TextButton(

                        onPressed:
                        provider.goToLogin,

                        child: const Text(
                          'Iniciar sesión',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}