import 'package:flutter/material.dart';

_alerta(BuildContext context) {
  return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(" Salir "),
          content: Text(" Estas seguro de cerrar sesion"),
          actions: [
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(elevation: 20),
              child: const Text("Si"),
            )
          ],
        );
      });
}
