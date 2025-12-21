import 'package:basics_c17_maadi/Hotel.dart';
import 'package:basics_c17_maadi/details_screen.dart';
import 'package:flutter/material.dart';

import 'TitleWidget.dart';

class HotelWidget extends StatelessWidget {
  String title;
  String imagePath;
  HotelWidget({required this.title,required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      alignment: Alignment.bottomCenter,
      children: [
        InkWell(
          onTap: () {
            Navigator.of(context).pushReplacement(MaterialPageRoute(
              builder: (context) =>Text("") ,
            )
            );
          },
          child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16)
              ),
              child: Image.asset(imagePath,fit: BoxFit.fill,width: double.infinity,
                height: double.infinity,)),
        ),
        // callback function
        // anonymous function
        ElevatedButton(
            onPressed: (){
              // Navigation
              Navigator.of(context).pushNamed(
                  DetailsScreen.routeName,
                  arguments: Hotel(title: title, image: imagePath));
            },
            child: Text(title)
        )
      ],
    );
  }
  void onClick(){
    print("CLicked");
  }
}
