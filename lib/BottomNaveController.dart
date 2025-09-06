import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newapp/fragments/FragCategory.dart';
import 'package:newapp/fragments/FragFavourite.dart';
import 'package:newapp/fragments/FragHome.dart';

class BottomNaveController extends StatefulWidget {
  const BottomNaveController({super.key});


  @override
  State<BottomNaveController> createState() => _BottomNaveControllerState();
}

class _BottomNaveControllerState extends State<BottomNaveController> {

 int _currentIndex=0;

 final pages=[
   FragHome(),
   FragCategory(),
   Fragfavourite()
 ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bottom Navigation"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24
        ),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (int index){
            _currentIndex=index;
           setState(() {

           });
          },
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home),
              label: 'home'
            ),
            BottomNavigationBarItem(
                            icon: Icon(Icons.category),
                          label: 'category'
                        ),
            BottomNavigationBarItem(
                            icon: Icon(Icons.favorite),
                          label: 'favourite'
                        ),


      ]),
    );
  }
}
