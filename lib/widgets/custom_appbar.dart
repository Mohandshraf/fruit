  import 'package:flutter/material.dart';

AppBar buildAppBar(context, {required String title}) {
    return AppBar(
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back_ios_new),
      ),
      centerTitle: true,
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.black,
          fontSize: 19,
          fontFamily: "Cairo",
        ),
      ),
    );
  }

