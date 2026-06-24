import "package:flutter/material.dart";
Widget respostagulosa(String texto) {
  return Padding(
    padding: const EdgeInsets.all(5),
    child: Text(
      texto,
      style: const TextStyle(
        fontSize: 16,
        fontFamily: "Arial",
      ),
    ),
  );
}