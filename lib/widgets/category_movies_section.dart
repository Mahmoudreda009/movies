import 'package:flutter/material.dart';
import 'package:movies/apis/api_manager.dart';
import 'package:movies/models/movies_model.dart';
import 'package:movies/screens/browse_screen.dart';
import 'package:movies/screens/dashboard_screen.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/movies_widget.dart';

class CategoryMoviesSection extends StatelessWidget {
  final String category;

  const CategoryMoviesSection({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(category, style: AppTextStyles.white20Regular),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) =>
                          DashboardScreen(pageIndex: 2,selectedCat : category),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Text("See more", style: AppTextStyles.yellow14Regular),

                    const SizedBox(width: 5),

                    const Icon(
                      Icons.arrow_forward,
                      size: 18,
                      color: AppColors.yellow,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(
          height: 200,
          child: FutureBuilder<List<MoviesModel>>(
            future: ApiManager.getMoviesByCategory(category),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Center(child: Text("Error loading movies"));
              }

              var movies = snapshot.data!;

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 140,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: MoviesWidget(movie: movies[index]),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
