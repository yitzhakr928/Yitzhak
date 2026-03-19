import 'package:flutter/material.dart';
import 'package:gestion_clientes/features/login/domain/login_pageLogif.dart';
import 'package:gestion_clientes/features/login/presentation/bloc/gestos_global.dart';

import 'package:gestion_clientes/features/login/presentation/pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  _MyAppState();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<dynamic>(
      valueListenable: GestosGlobal.esActivo,
      builder: (context, value, child) {
        return MaterialApp(
          theme: cambiarTema(value),
          home: Login(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
