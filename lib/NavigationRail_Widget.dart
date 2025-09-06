import 'package:flutter/material.dart';

import 'fragments/FragCategory.dart';
import 'fragments/FragFavourite.dart';
import 'fragments/FragHome.dart';

class NavigationRail_Widget extends StatefulWidget {
  const NavigationRail_Widget({super.key});

  @override
  State<NavigationRail_Widget> createState() => _NavigationRail_WidgetState();
}

class _NavigationRail_WidgetState extends State<NavigationRail_Widget> {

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
      body:
      Row(
        children: [
          NavigationRail(

            labelType: NavigationRailLabelType.all,

            onDestinationSelected: (int index){


              setState(() {

                _currentIndex=index;
              });
            },

              destinations: [
                NavigationRailDestination(icon:
                Icon(Icons.home),
                    label: Text('Home')),
                NavigationRailDestination(icon:
                Icon(Icons.home),
                    label: Text('Category')),
                NavigationRailDestination(icon:
                Icon(Icons.home),
                    label: Text('Favourite')),
          ],


              selectedIndex: _currentIndex),
          Expanded(child: pages[_currentIndex]),
        ],

      ),
    );
  }
}
