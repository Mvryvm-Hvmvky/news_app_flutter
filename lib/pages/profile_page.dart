import 'package:flutter/material.dart';
import 'package:news_app/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    var provider = context.read<AuthProvider>();
    var user = provider.loginModel!.user;
    return Scaffold(
      appBar: _appBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Align(
          alignment: AlignmentGeometry.topLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start ,
            children: [
              Text('Name: ${user?.name}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              Text('Email: ${user?.email}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Phone Number: ${user?.phoneNumber}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
            ],
          ),
        ),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      title: Text(
        'Profile',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 240, 24, 9),
          fontSize: 30,
        ),
      ),
      centerTitle: true,
    );
  }
}
