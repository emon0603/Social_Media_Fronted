import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class ProfilePage extends StatelessWidget {
  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(onPressed: ()=> auth.logout(), icon: Icon(Icons.logout))
        ],
      ),
      body: Obx(()=> auth.user.value == null ? Center(child: Text('No user')) : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: \${auth.user.value!.name}'),
            Text('Email: \${auth.user.value!.email}'),
            if (auth.user.value!.phone != null) Text('Phone: \${auth.user.value!.phone}'),
          ],
        ),
      )),
    );
  }
}
