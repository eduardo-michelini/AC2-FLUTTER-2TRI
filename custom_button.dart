import "package:flutter/material.dart";
Widget botaozao(String texto, VoidCallback funcao) {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: ElevatedButton(
      onPressed: funcao,
      child: Text(
        texto,
        style: const TextStyle(color: Color.fromARGB(255, 29, 0, 27)),
 
      ),
    ),
  );
}