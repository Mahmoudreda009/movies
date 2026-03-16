import 'package:flutter/material.dart';
import 'package:movies/apis/api_manager.dart';
import 'package:movies/models/movies_model.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/widgets/movies_widget.dart';
import 'package:movies/widgets/category_movies_section.dart';
import 'package:movies/widgets/custom_bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<MoviesModel>> allMovies;
  final PageController _pageController = PageController(viewportFraction: 0.6);

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    allMovies = ApiManager.getAllMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<MoviesModel>>(
        future: allMovies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          var movies = snapshot.data!;

          return Stack(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: Container(
                  key: ValueKey(movies[_currentIndex].image),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(movies[_currentIndex].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                  foregroundDecoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.black.withOpacity(.2),
                        AppColors.black.withOpacity(.8),
                        AppColors.black,
                      ],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Image.asset(
                        AppAssets.availableNow,
                        height: 100,
                        width: 280,
                      ),
                      SizedBox(
                        height: 350,
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: movies.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            double scale = _currentIndex == index ? 1 : 0.85;

                            return TweenAnimationBuilder(
                              duration: const Duration(milliseconds: 350),
                              tween: Tween(begin: scale, end: scale),
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value,
                                  child: MoviesWidget(movie: movies[index]),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      Image.asset(AppAssets.watchNow, height: 140, width: 350),
                      const CategoryMoviesSection(category: "Action"),
                      const CategoryMoviesSection(category: "Comedy"),
                      const CategoryMoviesSection(category: "Horror"),
                      SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
