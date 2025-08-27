import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.keyboardType,
    this.preffixIcon,
    this.onSaved,  
    this.obscureText = false,
  });
  final void Function(String?)? onSaved;
  final String hintText;
  final TextInputType? keyboardType;
  final Widget? preffixIcon;
  final bool obscureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      onSaved: onSaved,
      validator: (value) {
        if (value!.isEmpty) {
          return "This Valid is Empty";
        }
        return null;
      },
      keyboardType: keyboardType,
      textAlign: TextAlign.right,
      cursorColor: Colors.black,
      decoration: InputDecoration(
        prefixIcon: preffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(
          color: Color.fromARGB(255, 202, 202, 200),
          fontSize: 13,
          fontFamily: "Cairo",
          fontWeight: FontWeight.w700,
        ),
        filled: true,
        fillColor: Color(0xfff9fafa),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Color(0xffe6e9e9)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Color(0xffe6e9e9)),
        ),
      ),
    );
  }
}
