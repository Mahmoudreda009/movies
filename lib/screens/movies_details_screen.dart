import 'package:flutter/material.dart';
import 'package:movies/apis/api_manager.dart';
import 'package:movies/helpers/firebase_user.dart';
import 'package:movies/models/movies_model.dart';
import 'package:movies/models/user_dm.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/custom_button.dart';
import 'package:movies/widgets/movie_stat.dart';
import 'package:movies/widgets/movies_widget.dart';

class MoviesDetailsScreen extends StatefulWidget {
  final int movieId;
  const MoviesDetailsScreen({super.key, required this.movieId});

  @override
  State<MoviesDetailsScreen> createState() => _MoviesDetailsScreenState();
}

class _MoviesDetailsScreenState extends State<MoviesDetailsScreen> {
  late Future<MoviesModel> movieDetails;
  late Future<List<MoviesModel>> moviesSuggestions;
  bool isAddedToHistory = false;

  @override
  void initState() {
    super.initState();
    movieDetails = ApiManager.getMovieDetails(widget.movieId);
    moviesSuggestions = ApiManager.getMovieSuggestions(widget.movieId);
  }

  void addToHistory(MoviesModel movie) async {
    if (isAddedToHistory) return;
    var user = UserDM.currentUser;
    if (user != null) {
      bool exists = user.history.any((item) => item['id'] == movie.id);
      if (!exists) {
        user.history.add({
          'id': movie.id,
          'title': movie.title,
          'image': movie.image,
          'rating': movie.rating,
        });
        await FirebaseUserUtils.updateUser(user);
      }
      isAddedToHistory = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: FutureBuilder<MoviesModel>(
        future: movieDetails,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellow),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
                style: const TextStyle(color: AppColors.white),
              ),
            );
          }

          MoviesModel movie = snapshot.data!;
          addToHistory(movie);

          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.network(
                        movie.backgroundImage,
                        width: double.infinity,
                        height: 450,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        height: 450,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.black.withOpacity(0.5),
                              AppColors.black.withOpacity(0.9),
                              AppColors.black.withOpacity(0.9),
                            ],
                            stops: const [0.3, 0.6, 0.9, 1.0],
                          ),
                        ),
                      ),
                      Image.asset(AppAssets.play, height: 90, width: 90),
                      Positioned(
                        top: 10,
                        left: 10,
                        right: 10,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(
                                Icons.arrow_back_ios,
                                color: AppColors.white,
                              ),
                            ),
                            const Icon(
                              Icons.bookmark_border,
                              color: AppColors.white,
                              size: 40,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          movie.title,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.white24Bold,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${movie.year}",
                          style: AppTextStyles.white20Regular.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(height: 15),
                        SizedBox(
                          width: double.infinity,
                          child: CustomButton(
                            backGroundColor: AppColors.red,
                            text: "Watch",
                            textColor: AppColors.white,
                            onPress: () {},
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            buildMovieStat(
                              Icons.favorite_rounded,
                              "${movie.likeCount}",
                              Colors.yellow,
                            ),
                            buildMovieStat(
                              Icons.access_time_filled,
                              "${movie.runtime}",
                              Colors.yellow,
                            ),
                            buildMovieStat(
                              Icons.star_rounded,
                              "${movie.rating}",
                              Colors.yellow,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Text("Screen Shots", style: AppTextStyles.white24Bold),
                        const SizedBox(height: 12),
                        ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: movie.screenshots.length,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  movie.screenshots[index],
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        Text("Similar", style: AppTextStyles.white24Bold),
                        const SizedBox(height: 12),
                        FutureBuilder<List<MoviesModel>>(
                          future: moviesSuggestions,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.yellow,
                                ),
                              );
                            }
                            List<MoviesModel> movies = snapshot.data ?? [];
                            return GridView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: movies.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.65,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                  ),
                              itemBuilder: (context, index) {
                                return MoviesWidget(movie: movies[index]);
                              },
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        Text("Summary", style: AppTextStyles.white24Bold),
                        const SizedBox(height: 12),
                        Text(
                          movie.summary,
                          style: AppTextStyles.white16Regular,
                        ),
                        const SizedBox(height: 12),
                        Text("Cast", style: AppTextStyles.white24Bold),
                        const SizedBox(height: 12),
                        ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: movie.cast.length,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                color: AppColors.grey,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: movie.cast[index].image == ""
                                          ? Icon(Icons.person)
                                          : Image.network(
                                              movie.cast[index].image,
                                              width: 70,
                                              height: 70,
                                              fit: BoxFit.cover,
                                            ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          " Name : ${movie.cast[index].name}",
                                          style: AppTextStyles.white20Regular,
                                        ),
                                        Text(
                                          " Character : ${movie.cast[index].character}",
                                          style: AppTextStyles.white20Regular,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        Text("Genres", style: AppTextStyles.white24Bold),
                        const SizedBox(height: 12),
                        GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: movie.genres.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 2.5,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                          itemBuilder: (context, index) {
                            return Container(
                              decoration: BoxDecoration(
                                color: AppColors.grey,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                child: Text(
                                  movie.genres[index],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
