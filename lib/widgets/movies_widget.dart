import 'package:flutter/material.dart';
import 'package:movies/ui/utils/app_routes.dart';
import '../models/movies_model.dart';

class MoviesWidget extends StatelessWidget {
  final MoviesModel movie;

  const MoviesWidget({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:(){
        Navigator.push(context, AppRoutes.moviesDetails(movie.id));      },
      child: Container(
        margin:  EdgeInsets.zero,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.5),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: Stack(
            children: [
              Image.network(
                movie.image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
      
              Positioned(
                top: 15,
                left: 15,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
      
                  child: Row(
                    children: [
                      Text(
                        movie.rating.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
      
                      const SizedBox(width: 4),
      
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
