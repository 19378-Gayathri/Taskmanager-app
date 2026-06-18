import 'package:flutter/material.dart';

import '../services/auth_service.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

import 'main_navigation.dart';

class RegisterScreen
    extends StatefulWidget {
  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool loading = false;

  Future<void> register() async {
    try {
      setState(() {
        loading = true;
      });

      await AuthService().register(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const MainNavigation(),
        ),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text("Register")),

      body: Padding(
        padding:
            const EdgeInsets.all(24),

        child: Column(
          children: [
            CustomTextField(
              controller:
                  emailController,
              hint: "Email",
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller:
                  passwordController,
              hint: "Password",
              obscure: true,
            ),

            const SizedBox(height: 25),

            loading
                ? const CircularProgressIndicator()
                : CustomButton(
                    title: "Register",
                    onPressed:
                        register,
                  ),
          ],
        ),
      ),
    );
  }
}