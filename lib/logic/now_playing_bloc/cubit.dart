import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kimit_netflix256/data/movie_model.dart';
import 'package:kimit_netflix256/logic/now_playing_bloc/state.dart';

class NowPlayingCubit extends Cubit<NowPlayingStates> {
  NowPlayingCubit() : super(NowPlayingInitialState());
  Dio dio = Dio();

  Future getNowPlayingMovies() async {
    emit(NowPlayingLoadingState());

    try {
      //1- get data
      //2- save data in model
      final response = await dio.get(
        "https://api.themoviedb.org/3/movie/now_playing?api_key=87903828b97a85b50c60fb3bbd960c55",
      );
      // لو الداتا جات بنجاااااااااحج
      if (response.statusCode == 200) {
        final data = MovieModel.fromJson(response.data);
        emit(NowPlayingSuccessState(movieModel: data));
      }

    } catch (e) {
      emit(NowPlayingErrorState(errorMessage: e.toString()));
    }
  }
}
