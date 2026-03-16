import 'package:flutter/material.dart';
import 'package:movies/apis/api_manager.dart';
import 'package:movies/models/movies_model.dart';
import 'package:movies/ui/utils/app_assets.dart';
import 'package:movies/ui/utils/app_colors.dart';
import 'package:movies/widgets/app_text_field.dart';
import 'package:movies/widgets/custom_bottom_nav_bar.dart';
import 'package:movies/widgets/movies_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int selectedIndex = 1;
  List<MoviesModel> searchResults = [];
  bool isLoading = false;
  String query = "";
  void _onSearch(String searchText) async {
    setState(() {
      query = searchText;
      if (searchText.isEmpty) {
        searchResults = [];
        isLoading = false;
        return;
      }
      isLoading = true;
    });

    try {
      var results = await ApiManager.searchMovies(searchText);
      setState(() {
        searchResults = results;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      debugPrint("Search Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(12),
                  child: AppTextField(
                    onChanged: (value) => _onSearch(value),
                    hint: "search",
                    prefixIcon: Image.asset(
                      AppAssets.search,
                      width: 25,
                      height: 20,
                    ),
                  ),
                ),

                Expanded(child: _buildBody()),
                SizedBox(height: 90),
              ],
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator(color: AppColors.yellow));
    }

    if (query.isEmpty || searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Image.asset(
              AppAssets.empty,
              height: 130,
              width: 130)],
        ),
      );
    }
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 6),
      itemCount: searchResults.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.6,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        return MoviesWidget(movie: searchResults[index]);
      },
    );
  }
}
