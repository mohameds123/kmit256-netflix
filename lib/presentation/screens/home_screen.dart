import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kimit_netflix256/logic/top_rated_bloc/cubit.dart';
import 'package:kimit_netflix256/presentation/widgets/top_rated_widget.dart';

import '../../logic/now_playing_bloc/cubit.dart';
import '../../logic/pupolar_bloc/cubit.dart';
import '../widgets/now_playing_widget.dart';
import '../widgets/popular_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context)=>NowPlayingCubit()..getNowPlayingMovies()),
        BlocProvider(create: (context) => PopularCubit()..getPopularMovies()),
        BlocProvider(create: (context) => TopRatedCubit()..getTopRatedMovies()),
      ],
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NowPlayingWidget(),
              SizedBox(height: 3,),
              Text("Popular on Netflix",
              style: TextStyle(
                fontSize: 20.92,
                fontWeight: FontWeight.w700,
                color: Colors.white
              ),
              ),
              SizedBox(height: 3,),

              PopularWidget(),
              SizedBox(height: 3,),
              Text("Top Rated",
                style: TextStyle(
                    fontSize: 20.92,
                    fontWeight: FontWeight.w700,
                    color: Colors.white
                ),
              ),
              SizedBox(height: 3,),
              TopRatedWidget(),
              SizedBox(height: 3,),


            ],
          ),
        ),
      ),
    );
  }
}
