import 'package:kimit_netflix256/data/movie_model.dart';

class NowPlayingStates {}

class NowPlayingInitialState extends NowPlayingStates {}

class NowPlayingLoadingState extends NowPlayingStates {}

class NowPlayingSuccessState extends NowPlayingStates {
  MovieModel movieModel;
  NowPlayingSuccessState ({required this.movieModel});
}

class NowPlayingErrorState extends NowPlayingStates {
  final String errorMessage;
  NowPlayingErrorState({required this.errorMessage});
}