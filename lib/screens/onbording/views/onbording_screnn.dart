import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:winga/components/dot_indicators.dart';
import 'package:winga/constants.dart';
import 'package:winga/route/route_constants.dart';

import 'components/onbording_content.dart';

class OnBordingScreen extends StatefulWidget {
  const OnBordingScreen({super.key});

  @override
  State<OnBordingScreen> createState() => _OnBordingScreenState();
}

class _OnBordingScreenState extends State<OnBordingScreen> {
  late PageController _pageController;
  int _pageIndex = 0;
  final List<Onbord> _onbordData = [
    Onbord(
      image: "assets/Illustration/tanzania_onboarding_0_light.svg",
      imageDarkTheme: "assets/Illustration/tanzania_onboarding_0_dark.svg",
      title: "Discover Tanzanian \nproducts you'll love",
      description:
          "Browse a wide variety of local and international products, carefully selected for Tanzanian shoppers.",
    ),
    Onbord(
      image: "assets/Illustration/tanzania_onboarding_1_light.svg",
      imageDarkTheme: "assets/Illustration/tanzania_onboarding_1_dark.svg",
      title: "Shop with confidence \nand security",
      description:
          "Our escrow system ensures your money is protected until you receive and approve your order.",
    ),
    Onbord(
      image: "assets/Illustration/tanzania_onboarding_2_light.svg",
      imageDarkTheme: "assets/Illustration/tanzania_onboarding_2_dark.svg",
      title: "Pay with your \nfavorite method",
      description:
          "Use M-Pesa, Tigo Pesa, Airtel Money, or other local payment options for easy transactions.",
    ),
    Onbord(
      image: "assets/Illustration/tanzania_onboarding_3_light.svg",
      imageDarkTheme: "assets/Illustration/tanzania_onboarding_3_dark.svg",
      title: "Track your delivery",
      description:
          "Winga partners with trusted local delivery services to ensure your package arrives safely and on time.",
    ),
    Onbord(
      image: "assets/Illustration/tanzania_onboarding_4_light.svg",
      imageDarkTheme: "assets/Illustration/tanzania_onboarding_4_dark.svg",
      title: "Connect with sellers",
      description:
          "Chat directly with verified Tanzanian sellers to ask questions and get the best deals on products.",
    ),
  ];

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, logInScreenRoute);
                  },
                  icon: SvgPicture.asset(
                    "assets/icons/Close.svg",
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _onbordData.length,
                  onPageChanged: (value) {
                    setState(() {
                      _pageIndex = value;
                    });
                  },
                  itemBuilder: (context, index) => OnbordingContent(
                    title: _onbordData[index].title,
                    description: _onbordData[index].description,
                    image: (Theme.of(context).brightness == Brightness.dark &&
                            _onbordData[index].imageDarkTheme != null)
                        ? _onbordData[index].imageDarkTheme!
                        : _onbordData[index].image,
                    isTextOnTop: index.isOdd,
                  ),
                ),
              ),
              Row(
                children: [
                  ...List.generate(
                    _onbordData.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(right: defaultPadding / 4),
                      child: DotIndicator(isActive: index == _pageIndex),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_pageIndex < _onbordData.length - 1) {
                          _pageController.nextPage(
                              curve: Curves.ease, duration: defaultDuration);
                        } else {
                          Navigator.pushNamed(context, logInScreenRoute);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                      ),
                      child: SvgPicture.asset(
                        "assets/icons/Arrow - Right.svg",
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: defaultPadding),
            ],
          ),
        ),
      ),
    );
  }
}

class Onbord {
  final String image, title, description;
  final String? imageDarkTheme;

  Onbord({
    required this.image,
    required this.title,
    this.description = "",
    this.imageDarkTheme,
  });
}
