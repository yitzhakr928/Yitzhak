// ignore: file_names
import 'package:flutter/material.dart';

int aumentar(int number) {
  number++;
  return number;
}

//cambio de tema de la app

//Patron singlenton
class Activo {
  static late Activo _instance;
  static bool _esActivo = false;

  Activo._internal();

  static Activo activador() {
    _instance = Activo._internal();
    return _instance;
  }

  void setEsActivo(bool esActivo) {
    _esActivo = esActivo;
  }

  bool getEsActivo() {
    return _esActivo;
  }

  void mostrarTema() {
    print("esActivo: $_esActivo");
  }
}

ThemeData cambiarTema(bool esActivo) {
  ThemeData theme;
  theme = esActivo ? ThemeData.dark() : ThemeData.light();
  return theme;
}
