import 'package:kimit_netflix256/data/movie_model.dart';

class TopRatedStates {}

class TopRatedInitial extends TopRatedStates {}

class TopRatedLoading extends TopRatedStates {}

class TopRatedSuccess extends TopRatedStates {
  final MovieModel movieModel;
  TopRatedSuccess({required this.movieModel});
}

class TopRatedError extends TopRatedStates {
  final String errorMessage;
  TopRatedError({required this.errorMessage});
}