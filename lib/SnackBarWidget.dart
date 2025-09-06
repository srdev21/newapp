import 'package:flutter/material.dart';

class SnackBarWidget extends StatelessWidget {
  const SnackBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Text Widget Demo"),
      backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24
        ),
      ),
      body:  Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("it's a snackbar, welcome"),
                  action:
                  SnackBarAction(
                      label: "Done!",
                      onPressed: (){
                      print("clicked");

                      }),

                )
              );
            }, child:

            Text("Check SnackBar",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,

            ),

            ),


            )
          ],
        ),
      ),
    );
  }
}
