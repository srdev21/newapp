import 'package:flutter/material.dart';
import  'package:delightful_toast/delight_toast.dart';


class inkWellAndGesture extends StatefulWidget {
  const inkWellAndGesture({super.key});

  @override
  State<inkWellAndGesture> createState() => _inkWellAndGestureState();
}

class _inkWellAndGestureState extends State<inkWellAndGesture> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar:
      AppBar(title: const Text("InkWell & Gesture"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24
        ),
      ),

      body:
      Padding(
        padding: EdgeInsets.all(25), // padding on all sides
        child: SingleChildScrollView(
          scrollDirection:Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Hello! You tapped the container 🎉",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      ),
                      ),
                      duration: Duration(seconds: 2),
                      backgroundColor: Colors.red.shade800,
                    ),
                  );
                },
                child: Container(
                  height: 200,
                  width: 150,
                  color: Colors.red,
                ),
              ),
              SizedBox(width: 50,),
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Hello! You tapped the container 🎉",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      duration: Duration(seconds: 2),
                      backgroundColor: Colors.green.shade800,
                    ),
                  );
                },
                child: Container(
                  height: 200,
                  width: 150,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),



    );
  }
}
