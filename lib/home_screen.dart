import 'package:basics_c17_maadi/HotelWidget.dart';
import 'package:basics_c17_maadi/TitleWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'Hotel.dart';

// hot restart -> build main
// hot reload -> build widget

class HomeScreen extends StatelessWidget {
  List<Hotel> hotels = [];
  static const String routeName = "h";
  HomeScreen(){
    for(int i=0;i<1000;i++){
      if(i.isEven){
        hotels.add(Hotel(title: "Hotel $i", image: "assets/images/sharm.png"));
      }else{
        hotels.add(Hotel(title: "Hotel $i", image: "assets/images/alex.png"));
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Alignment
      // containers
      // 1) Column
      // 2) Row
      // 3) Stack
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(children: [
                TitleWidget("Available Hotels"),
                SizedBox(width: 8,),
                TitleWidget("Recent Hotels"),
              ],),
              Expanded(
                // arrow function
                child: GridView.builder(
                    itemBuilder: ( context , index)=> HotelWidget(
                        title: hotels[index].title,
                        imagePath: hotels[index].image
                    ),
                    itemCount: hotels.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 3/4,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 8,
                    ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  HotelWidget convertToHotelWidget(Hotel h){
    return HotelWidget(title: h.title, imagePath: h.image);
  }

  /*Widget hotelBuilder(BuildContext context,int position){
    print(position);
    return HotelWidget(title: hotels[position].title, imagePath: hotels[position].image);
  }*/
}
