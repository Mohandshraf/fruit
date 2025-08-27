import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xffdcdede))),
        SizedBox(width: 16),
        Text(
          "أو",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontFamily: "Cairo",
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 16),
        Expanded(child: Divider(color: Color(0xffdcdede))),
      ],
    );
  }
}
