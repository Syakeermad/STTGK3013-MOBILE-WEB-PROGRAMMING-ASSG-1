import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final pass2C = TextEditingController();
  final phoneC = TextEditingController();

  final ApiService api = ApiService();
  bool loading = false;
  final _formKey = GlobalKey<FormState>();

  Future<void> register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    final result = await api.registerUser(
      nameC.text.trim(),
      emailC.text.trim(),
      passC.text,
      phoneC.text.trim(),
    );

    if (result["success"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result["message"]), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result["message"]), backgroundColor: Colors.red),
      );
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(
                controller: nameC,
                decoration: const InputDecoration(labelText: "Full Name"),
                validator: (v) => v!.isEmpty ? "Name required" : null,
              ),
              TextFormField(
                controller: emailC,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (v) {
                  if (v!.isEmpty) return "Email required";
                  if (!v.contains("@")) return "Invalid email";
                  return null;
                },
              ),
              TextFormField(
                controller: passC,
                decoration: const InputDecoration(labelText: "Password"),
                obscureText: true,
                validator: (v) =>
                    v!.length < 6 ? "Password must be at least 6 characters" : null,
              ),
              TextFormField(
                controller: pass2C,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Confirm Password"),
                validator: (v) => v != passC.text ? "Password mismatch" : null,
              ),
              TextFormField(
                controller: phoneC,
                decoration: const InputDecoration(labelText: "Phone"),
                validator: (v) {
                  if (v!.isEmpty) return "Phone required";
                  if (!RegExp(r'^[0-9]+$').hasMatch(v)) return "Numbers only";
                  return null;
                },
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: loading ? null : register,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Register"),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
