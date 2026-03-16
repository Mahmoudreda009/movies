import 'package:flutter/material.dart';
import 'package:movies/apis/api_manager.dart';
import 'package:movies/models/movies_model.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/ui/utils/app_styles.dart';
import 'package:movies/widgets/movies_widget.dart';

class BrowseScreen extends StatefulWidget {
  final String? selectedCategory;
  const BrowseScreen({super.key, this.selectedCategory});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  final List<String> categories = [
    "Action",
    "Adventure",
    "Animation",
    "Biography",
    "Comedy",
    "Crime",
  ];

  int selectedCategoryIndex = 0;
  int selectedNavIndex = 2;
  late Future<List<MoviesModel>> moviesFuture;

  @override
  void initState() {
    super.initState();

    if (widget.selectedCategory != null) {
      int index = categories.indexWhere(
            (cat) => cat.toLowerCase() == widget.selectedCategory!.toLowerCase(),
      );

      if (index != -1) {
        selectedCategoryIndex = index;
      }
    }

    moviesFuture = ApiManager.getMoviesByCategory(
      categories[selectedCategoryIndex].toLowerCase(),
    );
  }
  void _loadMovies() {
    moviesFuture = ApiManager.getMoviesByCategory(
      categories[selectedCategoryIndex].toLowerCase(),
    );
  }

  void _onCategoryTab(int index) {
    setState(() {
      selectedCategoryIndex = index;
      _loadMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 15),
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                padding: EdgeInsets.symmetric(horizontal: 12),
                itemBuilder: (context, index) {
                  bool isSelected = selectedCategoryIndex == index;
                  return GestureDetector(
                    onTap: () => _onCategoryTab(index),
                    child: Container(
                      margin: EdgeInsets.only(right: 12),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.yellow
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.yellow,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: isSelected
                              ? AppColors.black
                              : AppColors.yellow,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 15),

            Expanded(
              child: FutureBuilder<List<MoviesModel>>(
                future: moviesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.yellow,
                      ),
                    );
                  }
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "Something went wrong",
                        style: AppTextStyles.white16Regular,
                      ),
                    );
                  }

                  var movies = snapshot.data ?? [];

                  return GridView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    itemCount: movies.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      return MoviesWidget(movie: movies[index]);
                    },
                  );
                },
              ),
            ),

            SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}
