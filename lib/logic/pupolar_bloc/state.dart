import 'package:kimit_netflix256/data/movie_model.dart';

class PopularStates {}

class PopularInitial extends PopularStates {}

class PopularLoading extends PopularStates {}

class PopularSuccess extends PopularStates {
  MovieModel movieModel;
  PopularSuccess ({required this.movieModel});
}

class PopularError extends PopularStates {
  final String errorMessage;
  PopularError ({required this.errorMessage});
}