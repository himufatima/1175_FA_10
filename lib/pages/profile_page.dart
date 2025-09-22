import 'package:untitled15/auth/auth_service.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final authService = AuthService();
  void logout()async{
    await authService.signOut();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Text("Profile"),
            actions: [
              IconButton(onPressed: logout, icon: Icon(Icons.logout))
            ],
           ),
        );
    }
}
