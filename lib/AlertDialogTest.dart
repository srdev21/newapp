import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlertDialogTest extends StatefulWidget {
  const AlertDialogTest({super.key});

  @override
  State<AlertDialogTest> createState() => _AlertdialogState();
}

class _AlertdialogState extends State<AlertDialogTest> {
  alertDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return CupertinoAlertDialog(
          title: Text(
            "Hey, welcome. How was your day..!",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          content:

          Row(
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // background color
                  foregroundColor: Colors.white, // text (and icon) color
                ),
                child:
                Text(
                  "Fine",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(width: 20,),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange, // background color
                  foregroundColor: Colors.white, // text (and icon) color
                ),
                child:

                Text(
                  "Not,good",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AlertDialog"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            alertDialog();
          },

          child: Text(
            "Alert Dialog",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
        ),
      ),
    );
  }
}
