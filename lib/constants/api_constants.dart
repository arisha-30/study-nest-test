class ApiConstants {
  static const String baseUrl =
      'https://booknest-exam-api.vercel.app/api';

  static const String register = '$baseUrl/auth/register';
  static const String login = '$baseUrl/auth/login';
  static const String profile = '$baseUrl/auth/me';
  static const String books = '$baseUrl/books';
  static const String favorites = '$baseUrl/favorites';

  static String removeFavorite(int id) {
    return '$favorites/$id';
  }
}