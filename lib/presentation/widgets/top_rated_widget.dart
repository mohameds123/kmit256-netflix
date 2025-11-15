import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kimit_netflix256/logic/top_rated_bloc/cubit.dart';
import 'package:kimit_netflix256/logic/top_rated_bloc/state.dart';
import 'package:lottie/lottie.dart';

import '../screens/details_screen.dart';

class TopRatedWidget extends StatelessWidget {
  const TopRatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TopRatedCubit, TopRatedStates>(

      builder: (context, state) {
        if(state is TopRatedLoading){
          return Center(child: Lottie.asset("assets/animations/loading_animation.json"));
        }else if (state is TopRatedSuccess) {
          return SizedBox(
            height: 161,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsScreen(
                          movieModel:state.movieModel.results![index],

                        )));

                      },
                      child: Image.network("https://image.tmdb.org/t/p/w500${state.movieModel.results![index].posterPath!}")),
                );
              },
            ),
          );
        }else if (state is TopRatedError){
          return Center(child: Text(state.errorMessage));
        }return Center(child: Text("No Data Found"));

      },
    );
  }
}
