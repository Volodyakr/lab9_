import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FlutterLogo(size: 120),
              CustomTextField(
                controller: _loginController,
                label: "Логін (Email)",
                validator: Validators.email,
              ),
              CustomTextField(
                controller: _passwordController,
                label: "Пароль",
                validator: Validators.password,
                obscure: true,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Авторизація
                  }
                },
                child: Text("Увійти"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/register");
                },
                child: Text("Реєстрація"),
              ),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/reset");
                },
                child: Text("Відновити пароль"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}