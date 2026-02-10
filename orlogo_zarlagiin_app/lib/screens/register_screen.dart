import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Бүртгүүлэх"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Шинэ бүртгэл үүсгэх",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              const CustomTextField(
                hint: "Нэр",
                prefixIcon: Icon(Icons.person_outline),
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                hint: "Email",
                prefixIcon: Icon(Icons.email_outlined),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                hint: "Password",
                obscure: true,
                prefixIcon: Icon(Icons.lock_outline),
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: "Бүртгүүлэх",
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Бүртгэлтэй юу?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Нэвтрэх"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
