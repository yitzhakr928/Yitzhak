import 'package:flutter/material.dart';
import 'package:gestion_clientes/features/login/domain/login_pageLogif.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  int number = 0;

  @override
  Widget build(BuildContext context) {
    return loginPage();
  }

  Scaffold loginPage() {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        elevation: 2,
        title: Center(child: const Text('Gestion de Clientes')),
        backgroundColor: Colors.blue,
      ),
      body: Center(child: Text('$number')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            number = aumentar(number);
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
