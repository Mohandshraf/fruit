import 'package:commerc/constants/assets.dart';
import 'package:commerc/core/app_colors..dart';
import 'package:commerc/feautures/auth/presentation/views/login_view.dart';
import 'package:commerc/feautures/on_boarding/presentation/views/widgets/page_view_item.dart';
import 'package:commerc/widgets/custom_button.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  int currentpage = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                PageView(
                  onPageChanged: (index) {
                    setState(() {
                      currentpage = index;
                    });
                  },
                  children: [
                    PageViewItem(
                      subtitle:
                          "اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.",
                      image: Assets.assetsImagesFruits,
                      backgroundImage: Assets.assetsImagesBackground,
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "Fruit",
                            style: TextStyle(
                              color: Color.fromARGB(255, 10, 70, 12),
                              fontWeight: FontWeight.w900,
                              fontSize: 26,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          Text(
                            "HUB ",
                            style: TextStyle(
                              color: Color.fromARGB(255, 233, 173, 8),
                              fontWeight: FontWeight.w700,
                              fontSize: 26,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          Text(
                            "مرحبا بك في",
                            style: TextStyle(
                              fontFamily: "Cairo",
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                              fontSize: 26,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PageViewItem(
                      subtitle:
                          "نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية",
                      image: Assets.assetsImagesPineappleCuate1,
                      backgroundImage: Assets.assetsImagesVector,
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "ابحث وتسوق",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                              fontSize: 27,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // ===== Dots + Button Positioned =====
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      DotsIndicator(
                        dotsCount: 2,

                        decorator: DotsDecorator(
                          activeColor: currentpage == 0
                              ? AppColors.primaryColor
                              : const Color.fromARGB(
                                  255,
                                  0,
                                  0,
                                  0,
                                ).withOpacity(0.5),
                          color: currentpage == 1
                              ? AppColors.primaryColor
                              : AppColors.primaryColor.withOpacity(0.5),
                        ),
                      ),

                      SizedBox(height: 30),
                      if (currentpage == 1)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginView(),
                                ),
                              );
                            },
                            child: CustomButton(
                              child: const Text(
                                "ابدأ الآن",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
