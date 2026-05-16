import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: isObscure,
      decoration: InputDecoration(
        label: Text(name),
        prefixIcon: isPrefix ? Icon(icon) : null,
        suffixIcon: !isPrefix ? Icon(icon) : null,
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
