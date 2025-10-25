import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kimit_netflix256/data/movie_model.dart';
import 'package:kimit_netflix256/logic/pupolar_bloc/state.dart';

class PopularCubit extends Cubit <PopularStates>{
  PopularCubit () : super(PopularInitial());
  Dio dio = Dio();
  Future getPopularMovies () async {
    emit(PopularLoading());

    try {
      // get popular movie response
     final response = await dio.get("https://api.themoviedb.org/3/movie/popular?api_key=87903828b97a85b50c60fb3bbd960c55");
     if (response.statusCode == 200){
       // save in model

      final data =  MovieModel.fromJson(response.data);
       emit(PopularSuccess(movieModel: data));
     }


    }catch (e){
      emit(PopularError(errorMessage: e.toString()));
    }
  }
}