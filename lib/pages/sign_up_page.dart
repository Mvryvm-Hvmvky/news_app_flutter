import 'package:flutter/material.dart';
import 'package:news_app/pages/login_page.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:news_app/widgets/custom_field.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: Align(
        alignment: AlignmentGeometry.topCenter,
        child: SizedBox(
          height: 480,
          width: 350,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomField(
                      controller: _emailController,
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
                    SizedBox(height: 20),
                    CustomField(
                      controller: _nameController,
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
                    SizedBox(height: 20),
                    CustomField(
                      controller: _phoneNumberController,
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
                    SizedBox(height: 20),
                    CustomField(
                      controller: _passwordController,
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
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          var provider = context.read<AuthProvider>();
                          await provider.signUp(
                            email: _emailController.text,
                            password: _passwordController.text,
                            name: _nameController.text,
                            phoneNumber: _phoneNumberController.text,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                provider.signUpModel!.message,
                                style: TextStyle(color: Colors.white),
                              ),
                              duration: Duration(seconds: 3),
                              backgroundColor: !provider.signUpModel!.status
                                  ? Colors.redAccent
                                  : Colors.greenAccent,
                            ),
                          );
                          if (provider.signUpModel!.status) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size.fromWidth(350),
                      ),
                      child: Text(
                        'Submit',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 240, 24, 9),
                        ),
                      ),
                    ),
                    SizedBox(height: 15,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account? '),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          ),
                          style: TextButton.styleFrom(
                            overlayColor: Colors.transparent,
                          ),
                           child: Text('Login', style: TextStyle(color: const Color.fromARGB(255, 7, 112, 198), decoration: TextDecoration.underline, decorationColor:  const Color.fromARGB(255, 7, 112, 198)),),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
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
    centerTitle: true,
  );
}
