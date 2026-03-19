import 'package:flutter/material.dart';

class GestosGlobal {
  static final ValueNotifier<dynamic> esActivo = ValueNotifier<dynamic>(false);

  static void cambiarEsActivo(dynamic value) {
    esActivo.value = value;
  }
}
