import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: Card(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomField(
                controller: emailController,
                name: 'Email',
                icon: Icons.email,
                isPrefix: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email field is required';
                  } else if (!value.contains('@')) {
                    return "Email must contain '@' symbol";
                  } else {
                    return null;
                  }
                },
                isObscure: false,
              ),
              CustomField(
                controller: nameController,
                name: 'Name',
                icon: Icons.person,
                isPrefix: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Name field is required';
                  } else {
                    return null;
                  }
                },
                isObscure: false,
              ),
              CustomField(
                controller: phoneNumberController,
                name: 'Phone Number',
                icon: Icons.phone,
                isPrefix: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Phone number field is required';
                  } else {
                    return null;
                  }
                },
                isObscure: false,
              ),
              CustomField(
                controller: passwordController,
                name: 'Password',
                icon: Icons.password,
                isPrefix: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password field is required';
                  } else {
                    return null;
                  }
                },
                isObscure: true,
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var provider = context.read<AuthProvider>();
                    await provider.signUp(
                      email: emailController.text,
                      password: passwordController.text,
                      name: nameController.text,
                      phoneNumber: phoneNumberController.text,
                    );
                  }
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  AppBar _appBar() => AppBar(
    title: Text(
      "Sign Up",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: const Color.fromARGB(255, 240, 24, 9),
        fontSize: 30,
      ),
    ),
  );
}

class CustomField extends StatelessWidget {
  final TextEditingController controller;
  final String name;
  final String? Function(String?)? validator;
  final IconData icon;
  final bool isPrefix;
  final bool isObscure;

  const CustomField({
    super.key,
    required this.controller,
    required this.name,
    this.validator,
    required this.icon,
    required this.isPrefix,
    required this.isObscure,
  });

  //final bool isObscre;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: isObscure,
      decoration: InputDecoration(
        label: Text(name),
        prefixIcon: isPrefix ? Icon(Icons.email) : null,
        suffixIcon: !isPrefix ? Icon(Icons.email) : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 2.0),
        ),
      ),
    );
  }
}
