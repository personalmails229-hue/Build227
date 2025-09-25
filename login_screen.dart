import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthService _auth = AuthService();
  String phone = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('login'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(decoration: InputDecoration(labelText: 'phone'.tr()), onSaved: (v) => phone = v ?? ''),
            const SizedBox(height:20),
            ElevatedButton(onPressed: () {
              _formKey.currentState?.save();
              final user = _auth.login(phone);
              if (user!=null) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen(user: user)));
              else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('User not found (mock)')));
            }, child: Text('login'.tr())),
          ],),
        ),
      ),
    );
  }
}
