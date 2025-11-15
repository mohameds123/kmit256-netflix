import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kimit_netflix256/logic/now_playing_bloc/cubit.dart';
import 'package:kimit_netflix256/logic/now_playing_bloc/state.dart';
import 'package:kimit_netflix256/presentation/screens/details_screen.dart';
import 'package:lottie/lottie.dart';

class NowPlayingWidget extends StatelessWidget {
  const NowPlayingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NowPlayingCubit, NowPlayingStates>(
      builder: (context, state) {
        if (state is NowPlayingLoadingState){
          return Center(child: Lottie.asset("assets/animations/loading_animation.json"));
        }else if (state is NowPlayingSuccessState){
          return Stack(
            children: [

              SizedBox(
                height: 370,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.movieModel.results!.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailsScreen(
                            movieModel:state.movieModel.results![index],

                          )));
                        },
                        child: Image.network("https://image.tmdb.org/t/p/w500${state.movieModel.results![index].posterPath!}"));
                  },

                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 310.0, left: 110),
                child: Row(

                  children: [
                    Container(
                      width: 15,
                      height: 15,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.red
                      ),
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Text("Now Playing",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                          fontSize: 24
                      ),
                    )
                  ],
                ),
              )
            ],
          );
        }else if (state is NowPlayingErrorState){
          return Center(child: Text(state.errorMessage));
        }
        return Center(child: Text("No Data Found"));
      },
    );
  }
}
