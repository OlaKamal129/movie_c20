import 'package:flutter/material.dart';
import 'package:movie_c20/core/theme/app_colors.dart';
import 'package:movie_c20/models/movie_model.dart';
import 'package:movie_c20/screeen/movie_details_screen.dart';





class MovieCard extends StatelessWidget {
  final MovieModel movie;
  final double width;
  final double height;

  const MovieCard({
    super.key,
    required this.movie,
    this.width = 140,
    this.height = 210,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailsScreen(movieId: movie.id),
          ),
        );
  //       Navigator.pushNamed(
  // context,
  // '/movie-details',
  // arguments: movie.id,
// );
      },
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          children: [
            buildPoster(),
            buildRatingBadge(),
          ],
        ),
      ),
    );
  }

  Widget buildPoster() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        movie.mediumCoverImage,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: AppColors.card,
            child: const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          print('IMAGE ERROR: $error | URL: ${movie.mediumCoverImage}');
          return Container(
            width: width,
            height: height,
            color: AppColors.card,
            child: const Icon(Icons.movie, color: AppColors.textHint),
          );
        },
      ),
    );
  }

  Widget buildRatingBadge() {
    return Positioned(
      top: 8,
      left: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              movie.rating.toString(),
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 12),
            ),
            const SizedBox(width: 4),
            Image.asset('assets/Icons/star_icon.png', width: 12),
          ],
        ),
      ),
    );
  }
}