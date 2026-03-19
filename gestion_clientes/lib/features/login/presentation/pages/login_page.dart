import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gestion_clientes/features/login/domain/login_pageLogif.dart';
import 'package:gestion_clientes/features/login/presentation/bloc/gestos_global.dart';
import 'package:gestion_clientes/main.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _esActivo = false;
  int number = 0;
  Activo activo1 = Activo.activador();

  @override
  Widget build(BuildContext context) {
    return loginPage();
  }

  Scaffold loginPage() {
    return Scaffold(
      appBar: AppBar(
        actions: [
          CupertinoSwitch(
            value: _esActivo,
            inactiveTrackColor: const Color.fromARGB(255, 209, 209, 209),
            onChanged: (bool value) {
              setState(() {
                _esActivo = value;
                GestosGlobal.cambiarEsActivo(value);
              });
            },
          ),
        ],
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
