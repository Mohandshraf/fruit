import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    this.onPressed,
    required this.text,
    required this.image,
  });
  final void Function()? onPressed;
  final String text;
  final String image;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
            side: BorderSide(
              color: const Color.fromARGB(255, 204, 202, 202),
              width: 0.5,
            ),
          ),
        ),
        onPressed: onPressed,

        child: ListTile(
          visualDensity: VisualDensity(
            vertical: VisualDensity.minimumDensity
          ),
          trailing: SvgPicture.asset(image),
          title: Text(
            textAlign: TextAlign.center,
            text,
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
