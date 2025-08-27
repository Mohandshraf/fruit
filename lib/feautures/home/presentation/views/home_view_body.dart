import 'package:commerc/constants/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ListTile(
                  leading: SvgPicture.asset(Assets.assetsImagesProfileImage),
                  title: Text(
                    "صباح الخير",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Color(0xff949d9e),
                      fontSize: 16,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w600,
                    ),
                  )),
            ),
          )
        ],
      ),
    );
  }
}
