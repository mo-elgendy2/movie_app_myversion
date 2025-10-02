class NetworkConstants {
  NetworkConstants._();

  static final String baseUrl = 'https://api.themoviedb.org/3';
  static final String imageUrl = 'https://image.tmdb.org/t/p/w500';

  static const String tokenKey = 'Authorization';

  ///*(kaizen) must be encrypted and stored it in flutterSecureDB
  static final String token =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlYTFjNzQ1NmY1ZDRmZTA0MThkOGZjNDc0NTA2Mjk5ZiIsIm5iZiI6MTc1NjI3ODY3Ny40NzUwMDAxLCJzdWIiOiI2OGFlYWY5NWJiN2U0YTk1MzJiMzcwMWEiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.M7n6mVueLOUPzsOneXuck1Uof60TrukbeaBHMklVv1I';

  static final String langKey = 'language';
  static final String queryKey = 'query';
  static final String contentType = 'application/json';
}

// https://api.themoviedb.org/3/movie/now_playing?language=en-US&page=1
class EndPoints {
  static const String movieTrend = '/trending/movie/day';
  static const String nowPlaying = '/movie/now_playing';
  static const String upComing = '/movie/upcoming';
  static const String topRated = '/movie/top_rated';
  static const String popular = '/movie/popular';
  static const String detail = '/movie';
  static const String search = '/search/movie';
}

// https://api.themoviedb.org/3/movie/upcoming?language=en-US&page=1
