import 'package:flutter/material.dart';

class CustomTextBox extends StatelessWidget {
  final String title;
  const CustomTextBox({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(10),
        border: BoxBorder.all(color: Colors.blueGrey),
      ),
      height: 50,
      child: Center(
        child: Text(
          " $title ",
          style: TextStyle(color: Colors.deepPurple.shade800, fontSize: 22,
          fontWeight: FontWeight.w500
          ),
        ),
      ),
    );
  }
}
