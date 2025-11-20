import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class RegisterPage extends StatelessWidget {
  final AuthController auth = Get.find();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: nameCtrl, decoration: InputDecoration(labelText: 'Name')),
          TextField(controller: emailCtrl, decoration: InputDecoration(labelText: 'Email')),
          TextField(controller: passCtrl, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
          SizedBox(height: 12),
          Obx(()=> auth.isLoading.value ? CircularProgressIndicator() : ElevatedButton(
            onPressed: () => auth.register(nameCtrl.text.trim(), emailCtrl.text.trim(), passCtrl.text.trim()),
            child: Text('Register'),
          )),
          TextButton(onPressed: ()=> Get.back(), child: Text('Back to Login'))
        ]),
      ),
    );
  }
}
