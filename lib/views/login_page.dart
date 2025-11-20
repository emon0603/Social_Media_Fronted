import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends StatelessWidget {
  final AuthController auth = Get.find();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: emailCtrl, decoration: InputDecoration(labelText: 'Email')),
          TextField(controller: passCtrl, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
          SizedBox(height: 12),
          Obx(()=> auth.isLoading.value ? CircularProgressIndicator() : ElevatedButton(
            onPressed: () => auth.login(emailCtrl.text.trim(), passCtrl.text.trim()),
            child: Text('Login'),
          )),
          TextButton(onPressed: ()=> Get.toNamed('/register'), child: Text('Register'))
        ]),
      ),
    );
  }
}
