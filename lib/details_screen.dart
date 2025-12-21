import 'package:flutter/material.dart';

import 'Hotel.dart';

class DetailsScreen extends StatelessWidget {
  static const String routeName = "d";
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Hotel hotel = ModalRoute.of(context)?.settings.arguments as Hotel; //casting
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
      ),
      body: Align(
          alignment: Alignment.center,
          child: Column(
            children: [
              Text(hotel.title,style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 30
              ),),
              Image.asset(hotel.image)
            ],
          )),
    );
  }
}
