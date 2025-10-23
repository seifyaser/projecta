import 'package:flutter/material.dart';

class Textheader extends StatelessWidget {
  const Textheader({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
                "What are you \ncooking today?",
                style: const TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
    height: 1
  ),
              );
  }
} 