import 'package:flutter/material.dart';
import 'package:rich_readmore/rich_readmore.dart';

class DescripWidget extends StatelessWidget{
  const DescripWidget ({super.key});

  @override
  Widget build (BuildContext context){
    return   Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: RichReadMoreText.fromString(
        text: 'Rey (Daisy Ridley) finally manages to find the legendary Jedi knight, Luke Skywalker (Mark Hamill) on an island with a magical aura. The heroes of The Force Awakens including Leia, Finn',
        textStyle: TextStyle(color: Color.fromRGBO(188, 188, 188, 1) , fontSize: 14, fontWeight: FontWeight.w500),
        settings: LengthModeSettings(
          trimLength: 120,
          trimCollapsedText: 'Read more..',
          trimExpandedText: ' Readless ',
          onPressReadMore: () {
            /// specific method to be called on press to show more
          },
          onPressReadLess: () {
            /// specific method to be called on press to show less
          },
          lessStyle: TextStyle(color:Colors.white,fontSize: 16, fontWeight: FontWeight.w500),
          moreStyle: TextStyle(color:Colors.white,fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );

  }
}