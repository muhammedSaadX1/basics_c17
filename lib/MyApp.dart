import 'package:basics_c17_maadi/details_screen.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    Map<int,String> names = {
      111:"Ahmed",
      141:"Wael",
      244: "Fathy",
    };
    // search
    // list: O(n)
    // map: O(1) -> binary search tree
    print(names[141]);
    return MaterialApp(
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName:(context)=>HomeScreen(),
        DetailsScreen.routeName:(context) => DetailsScreen()
      },
     debugShowCheckedModeBanner: false,
    );
  }

}