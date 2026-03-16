import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_routes.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;

  final List<Map<String, String>> list = [
    {
      'image': AppAssets.onBoarding1,
      'title': "Find Your Next \n Favorite Movie Here",
      'description':
          "Get access to a huge library of movies to suit all tastes. You will surely like it.",
    },
    {
      'image': AppAssets.onBoarding2,
      'title': "Discover Movies",
      'description':
          'Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.',
    },
    {
      'image': AppAssets.onBoarding3,
      'title': 'Explore All Genres',
      'description':
          'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
    },
    {
      'image': AppAssets.onBoarding4,
      'title': 'Create Watchlist',
      'description':
          'Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.',
    },
    {
      'image': AppAssets.onBoarding5,
      'title': 'Rate, Review, and Learn',
      'description':
          'Share your thoughts on the movies you\'ve watched. Dive deep into film details and help others discover great movies with your reviews.',
    },
    {
      'image': AppAssets.onBoarding6,
      'title': 'Start Watching Now',
      'description': '',
    },
  ];
  final List<LinearGradient> gradients = [
    LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0x001E1E1E),
        Color(0x80121312),
        Color(0xE8121312),
        Color(0xFF121312),
      ],
    ),
    LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x00084250), Color(0xFF084250)],
    ),
    LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x0085210E), Color(0xFF85210E)],
    ),
    LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x004C2471), Color(0xFF4C2471)],
    ),
    LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x00601321), Color(0xFF601321)],
    ),
    LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x002A2C30), Color(0xFF2A2C30)],
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Image.asset(
              list[currentIndex]['image']!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(gradient: gradients[currentIndex]),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: currentIndex == 0
                      ? Colors.transparent
                      : AppColors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      list[currentIndex]['title']!,
                      style: AppTextStyles.white24Bold,
                    ),
                    if (currentIndex != 5) ...[
                      SizedBox(height: 10),
                      Text(
                        textAlign: TextAlign.center,
                        list[currentIndex]['description']!,
                        style: AppTextStyles.white14Regular,
                      ),
                    ],

                    SizedBox(height: 10),
                    CustomButton(
                      text: currentIndex == 0
                          ? "Explore Now"
                          : currentIndex == 5
                          ? "Finish"
                          : "Next",
                      textColor: AppColors.black,
                      onPress: () {
                        if (currentIndex < list.length - 1) {
                          setState(() {
                            currentIndex++;
                          });
                        } else {
                          Navigator.pushReplacement(context, AppRoutes.login);
                        }
                      },
                    ),
                    if (currentIndex != 0 && currentIndex != 1) ...[
                      SizedBox(height: 10),
                      CustomButton(
                        isOutLine: true,
                        text: "Back",
                        onPress: () {
                          setState(() {
                            currentIndex--;
                          });
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
