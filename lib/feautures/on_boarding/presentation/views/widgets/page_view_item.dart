import 'package:commerc/constants/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    required this.subtitle,
    required this.image,
    required this.backgroundImage,
    required this.title,
  });

  final String subtitle;
  final String image, backgroundImage;
  final Widget title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.5,
          child: Stack(
            children: [
              SizedBox(height: 5),
              Positioned.fill(
                child: SvgPicture.asset(backgroundImage, fit: BoxFit.fill),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
                child: Align(
                  alignment: Alignment.center,
                  child: SvgPicture.asset(image, width: 250, height: 250),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 64),
        title,
        SizedBox(height: 24),
        Text(
          maxLines: 4,
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xff4E5556),
            fontWeight: FontWeight.w300,
            fontSize: 13,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    );
  }
}
