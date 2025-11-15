import 'package:flutter/material.dart';
//import 'package:flutter_application_17/presentation/screens/home_screen.dart';


class ActionWidgetDetailsscreen extends StatelessWidget {
  const ActionWidgetDetailsscreen ({super.key});

  @override
  Widget build(BuildContext context){
    return Stack(
      children: [
        Image.asset("assets/images/details_test.jpg"),
        Positioned(
          top: 20,
          child:  IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios, size:40, color: Colors.black),
          ),

        ),



      ],
    );
  }
}