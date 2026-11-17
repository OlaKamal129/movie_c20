import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/movie_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  String? get userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> toggleFavorite(MovieModel movie, bool isFavorite) async {
    if (userId == null) return;
    
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(movie.id.toString());

    if (isFavorite) {
      await docRef.set({
        'id': movie.id,
        'title': movie.title,
        'year': movie.year,
        'rating': movie.rating,
        'runtime': movie.runtime,
        'large_cover_image': movie.largeCoverImage,
        'like_count': movie.likeCount,
        'genres': movie.genres,
        'medium_screenshot_image1': movie.screenshots.isNotEmpty ? movie.screenshots[0] : '',
      });
    } else {
      await docRef.delete();
    }
  }

  Stream<bool> isMovieFavorite(int movieId) {
    if (userId == null) return Stream.value(false);

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(movieId.toString())
        .snapshots()
        .map((doc) => doc.exists);
  }

  Stream<List<MovieModel>> getFavoriteMovies() {
    if (userId == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data();
            return MovieModel(
              id: data['id'] ?? 0,
              title: data['title'] ?? '',
              year: data['year'] ?? 0,
              rating: (data['rating'] ?? 0).toDouble(),
              runtime: data['runtime'] ?? 0,
              likeCount: data['like_count'] ?? 0,
              summary: '',
              genres: data['genres'] != null ? List<String>.from(data['genres']) : [],
              mediumCoverImage: data['large_cover_image'] ?? '',
              largeCoverImage: data['large_cover_image'] ?? '',
              backgroundImage: '',
              screenshots: data['medium_screenshot_image1'] != null && data['medium_screenshot_image1'].toString().isNotEmpty
                  ? [data['medium_screenshot_image1']]
                  : [],
              cast: [],
            );
          }).toList();
        });
  }
}