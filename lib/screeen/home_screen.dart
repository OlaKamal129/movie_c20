import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:movie_c20/core/theme/app_colors.dart';
import 'package:movie_c20/screeen/search_screen.dart';
import 'package:movie_c20/services/api_service.dart';
import '../models/movie_model.dart';

import '../widgets/movie_card.dart';

class HomeScreen extends StatefulWidget {
   static const String routeName = '/home';
  

  final VoidCallback? onSeeMorePressed;

  const HomeScreen({super.key, this.onSeeMorePressed});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MoviesApiService api = MoviesApiService();
  late final Future<List<List<MovieModel>>> moviesFuture;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    moviesFuture = Future.wait([
      api.getMovies(limit: 10, minimumRating: 7),
      api.getMovies(genre: 'Action', limit: 10),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<List<MovieModel>>>(
      future: moviesFuture,
      builder: (context, snapshot) {
  if (snapshot.connectionState == ConnectionState.waiting) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.primary),
    );
  }

  if (snapshot.hasError) {
    return const Center(
      child: Text(
       'Something went wrong, check your internet',
        style: const TextStyle(color: Colors.red, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }

  if (!snapshot.hasData || snapshot.data == null) {
    return const Center(
      child: Text(
        'No data found',
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  final availableMovies = snapshot.data![0];
  final actionMovies = snapshot.data![1];

  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildAvailableNow(availableMovies),
        buildGenreSection('Action', actionMovies),
        const SizedBox(height: 20),
      ],
    ),
  );
},
      // builder: (context, snapshot) {
      //   if (snapshot.connectionState == ConnectionState.waiting) {
      //     return const Center(
      //       child: CircularProgressIndicator(color: AppColors.primary),
      //     );
      //   }
      //   if (snapshot.hasError) {
      //     return const Center(
      //       child: Text(
      //         'Something went wrong, check your internet',
      //         style: TextStyle(color: AppColors.textPrimary),
      //       ),
      //     );
      //   }

      //   final availableMovies = snapshot.data![0];
      //   final actionMovies = snapshot.data![1];

      //   return SingleChildScrollView(
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: [
      //         buildAvailableNow(availableMovies),
      //         buildGenreSection('Action', actionMovies),
      //         const SizedBox(height: 20),
      //       ],
      //     ),
      //   );
      // },
    );
  }

  Widget buildAvailableNow(List<MovieModel> movies) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Stack(
      children: [
        if (movies.isNotEmpty) buildBackground(movies[currentIndex]),
        Column(
          children: [
            SizedBox(height: topPadding + 20),
            buildTitleImage(
              'assets/images/available_now.png',
              'Available Now',
              fallbackSize: 36,
            ),
            const SizedBox(height: 20),
            CarouselSlider(
              options: CarouselOptions(
                height: 400,
                viewportFraction: 0.6,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                enableInfiniteScroll: false,
                onPageChanged: (index, reason) {
                  setState(() => currentIndex = index);
                },
              ),
              items: movies.map((movie) {
                return MovieCard(movie: movie, width: 240, height: 360);
              }).toList(),
            ),
            const SizedBox(height: 20),
            buildTitleImage(
              'assets/images/watch_now.png',
              'Watch Now',
              fallbackSize: 40,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ],
    );
  }

  Widget buildBackground(MovieModel movie) {
    return Positioned.fill(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: Stack(
          key: ValueKey(movie.id),
          fit: StackFit.expand,
          children: [
            Image.network(
              movie.largeCoverImage,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (context, error, stackTrace) {
                return Container(color: AppColors.background);
              },
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.background.withOpacity(0.7),
                    AppColors.background.withOpacity(0.85),
                    AppColors.background,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTitleImage(
      String imagePath,
      String fallbackText, {
        required double fallbackSize,
      }) {
    return Image.asset(
      imagePath,
      height: 70,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Text(
          fallbackText,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: fallbackSize,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        );
      },
    );
  }

  Widget buildGenreSection(String genre, List<MovieModel> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                genre,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                 onTap: widget.onSeeMorePressed ?? (){Navigator.pushNamed(context, SearchScreen.routeName);},
                child: const Text(
                  'See More >',
                  style: TextStyle(color: AppColors.primary, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: movies.map((movie) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: MovieCard(movie: movie),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}