import 'package:flutter/material.dart';
import 'package:teladelogin/pages/telalogin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Login e Cadastro',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        useMaterial3: true,
      ),

      home: const TelaLogin(),
    );
  }
}