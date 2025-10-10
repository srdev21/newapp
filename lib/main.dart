import 'package:flutter/material.dart';
import 'package:newapp/AppBarPractice.dart';
import 'package:newapp/BottomNaveController.dart';
import 'package:newapp/BottomSheetWidget.dart';
import 'package:newapp/DrawerPractice.dart';
import 'package:newapp/ExitDialog_LA.dart';
import 'package:newapp/NavigationRail_Widget.dart';
import 'package:newapp/SnacbarBluePrint.dart';
import 'package:newapp/SnackBarWidget.dart';
import 'package:newapp/TimeAndDatePicker.dart';
import 'package:newapp/inkWellAndGesture.dart';

import 'AlertDialogTest.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red, brightness: Brightness.light,
      ),
      home: DrawerPractice()
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                spacing: 10,
                children: [
                  Text("Bismillahir Rahmanir Rohim",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,

                        color: Colors.blueAccent
                    ),
                  ),
                  Image.asset('assets/images/ikra.jpg',
                  width: 200,
                    height: 200,
                    alignment: Alignment.center,
                  ),Image.network("https://www.shutterstock.com/image-vector/swords-battle-cartoon-sword-cross-260nw-2438827149.jpg",
                    width: 200,
                    height: 200,
                    alignment: Alignment.center,
                  ),
                ],


              ),
            ),
          ),
        )
    );
  }
}


//=====================================================
//=====================================================

//import 'package:flutter/material.dart';
//
// class WidgetDemo extends StatelessWidget {
//   const WidgetDemo({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Text Widget Demo"),
//       backgroundColor: Colors.blueAccent,
//         titleTextStyle: TextStyle(
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//           fontSize: 24
//         ),
//         ),
//       body: const Center(
//         child: Text(
//           "Hello, Flutter Widgets!",
//           style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }
// }


//=====================================================
//=====================================================