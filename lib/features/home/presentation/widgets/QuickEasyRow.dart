import 'package:flutter/material.dart';

class QuickeasyRow extends StatelessWidget {
  const QuickeasyRow({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Quick & Easy",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(color: const Color.fromARGB(255, 77, 158, 137),),
                  ),
                ],
              );
  }
}