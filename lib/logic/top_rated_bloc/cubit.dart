import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kimit_netflix256/data/movie_model.dart';
import 'package:kimit_netflix256/logic/top_rated_bloc/state.dart';

class TopRatedCubit extends Cubit<TopRatedStates> {
  TopRatedCubit() : super(TopRatedInitial());

  Dio dio = Dio();

  Future getTopRatedMovies() async {
    emit(TopRatedLoading());

    try {
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/top_rated?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      if (response.statusCode == 200) {
        final data = MovieModel.fromJson(response.data);
        emit(TopRatedSuccess(movieModel: data));
      }
    } catch (e) {
      emit(TopRatedError(errorMessage: e.toString()));
    }
  }
}
