class MoviesModel {
  final int id;
  final String title;
  final int year;
  final double rating;
  final int runtime;
  final String summary;
  final String image;
  final String backgroundImage;
  final List<String> genres;
  final String trailer;
  final List<String> screenshots;
  final List<CastModel> cast;
  final int likeCount;

  MoviesModel({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.summary,
    required this.image,
    required this.backgroundImage,
    required this.genres,
    required this.trailer,
    required this.screenshots,
    required this.cast,
    required this.likeCount,
  });

  factory MoviesModel.fromJson(Map<String, dynamic> json) {
    return MoviesModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? "No Title",
      year: json['year'] ?? 0,
      rating: (json['rating'] ?? 0).toDouble(),
      runtime: json['runtime'] ?? 0,
      summary: json['description_full'] ?? json['description_intro'] ?? "",
      image: json['medium_cover_image'] ?? "",
      backgroundImage: json['background_image'] ?? "",
      genres: List<String>.from(json['genres'] ?? []),
      trailer: json['yt_trailer_code'] ?? "",
      screenshots: [
        json['large_screenshot_image1'] ?? "",
        json['large_screenshot_image2'] ?? "",
        json['large_screenshot_image3'] ?? "",
      ],
      cast: (json['cast'] as List? ?? [])
          .map((actor) => CastModel.fromJson(actor))
          .toList(),
      likeCount: json['like_count'] ?? 0,
    );
  }
}

class CastModel {
  final String name;
  final String character;
  final String image;

  CastModel({
    required this.name,
    required this.character,
    required this.image,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    return CastModel(
      name: json['name'] ?? "",
      character: json['character_name'] ?? "",
      image: json['url_small_image'] ?? "",
    );
  }
}