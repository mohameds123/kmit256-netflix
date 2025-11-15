import 'package:flutter/material.dart';
import 'package:kimit_netflix256/data/movie_model.dart';

import '../widgets/action_widget.dart';
import '../widgets/description_widget.dart';
import '../widgets/related_widget.dart';

class DetailsScreen extends StatelessWidget {
  Results movieModel;
   DetailsScreen({super.key, required this.movieModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ActionWidgetDetailsscreen(),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Text(movieModel.title!,style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
              ),
              ),
            ),
            SizedBox(height: 5,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                children: [
                  Icon(Icons.access_time_sharp , color:Color.fromRGBO(188, 188, 188, 1), size: 16,),
                  SizedBox(width: 3,),
                  Text("152 minutes" ,style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(188, 188, 188, 1)),),

                  SizedBox(width: 10,),

                  Icon(Icons.star_rate_rounded , color:Color.fromRGBO(188, 188, 188, 1), size: 16,),
                  SizedBox(width: 2,),
                  Text("${movieModel.voteAverage} (IMDb)" ,style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(188, 188, 188, 1)),),

                ],
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Divider(
                color: const Color.fromARGB(53, 158, 158, 158),
                thickness: 1,
                endIndent: 10,),
            ),
            SizedBox(height: 6,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Text("Genre: Action" , style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white
              ),),
            ),
            SizedBox(height: 6,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Divider(
                color: const Color.fromARGB(53, 158, 158, 158),
                thickness: 1,
                endIndent: 10,),),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Text("Description" , style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white
              ),),
            ),
            SizedBox(height: 7,),


            DescripWidget(),


            SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Text("Related Movies" , style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white
              ),),
            ),
            SizedBox(height: 8,),

            RelatedWidget(),


            SizedBox(height: 22,),
            //FooterWidget(),
            SizedBox(height: 6,),
          ],

        ),
      ),

    );

  }
}