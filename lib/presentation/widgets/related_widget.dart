import 'package:flutter/material.dart';

class RelatedWidget extends StatelessWidget{
  const RelatedWidget ({super.key});

  @override
  Widget build (BuildContext context){
    return  SizedBox(height: 106,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 4,
          itemBuilder: (context,index){
            return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),

                child: Image.asset("assets/images/Related_widget.jpg"));

          }
      ),
    );

  }
}