import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../services/auth_service.dart';
import '../models/user.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthService _auth = AuthService();
  String name='', phone='', email='', city='', district='', state='';
  UserType userType = UserType.Labour;
  SkillCategory? skill = SkillCategory.DailyLabour;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('register'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(children: [
            TextFormField(decoration: InputDecoration(labelText: 'name'.tr()), onSaved: (v)=>name=v ?? ''),
            TextFormField(decoration: InputDecoration(labelText: 'phone'.tr()), onSaved: (v)=>phone=v ?? ''),
            TextFormField(decoration: InputDecoration(labelText: 'email'.tr()), onSaved: (v)=>email=v ?? ''),
            TextFormField(decoration: InputDecoration(labelText: 'city'.tr()), onSaved: (v)=>city=v ?? ''),
            DropdownButtonFormField<UserType>(value: userType, items: UserType.values.map((e)=>DropdownMenuItem(value: e, child: Text(e.toString().split('.').last))).toList(), onChanged: (v)=>setState(()=>userType=v!)),
            if (userType==UserType.Labour) DropdownButtonFormField<SkillCategory>(value: skill, items: SkillCategory.values.map((e)=>DropdownMenuItem(value:e, child: Text(e.toString().split('.').last))).toList(), onChanged: (v)=>setState(()=>skill=v)),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: () {
              _formKey.currentState?.save();
              final u = _auth.registerUser(name: name, type: userType, skill: skill, state: state, district: district, city: city, phone: phone, email: email);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registered id: ${u.id} (mock)')));
              Navigator.pop(context);
            }, child: Text('submit'.tr())),
          ],),
        ),
      ),
    );
  }
}
