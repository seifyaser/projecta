import 'package:flutter/material.dart';

class Categoryitem extends StatelessWidget {
  const Categoryitem( {super.key, required this.label, required this.selected});
 final String label;
 final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
    margin: const EdgeInsets.only(right: 10),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: const Color(0xff538b9d),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30), 
        side: BorderSide(
          color: selected ? Colors.transparent : Colors.grey.shade300,
        ),
      ),
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black,
        fontWeight: FontWeight.w500,
      ),
      onSelected: (_) {},
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8), // للتحكم في العرض
    ),
  );
  }
}