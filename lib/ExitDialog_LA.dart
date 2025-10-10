import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ExitDialog_LA extends StatefulWidget {
  const ExitDialog_LA({super.key});

  @override
  State<ExitDialog_LA> createState() => _ExitDialog_LAState();
}

class _ExitDialog_LAState extends State<ExitDialog_LA> {

  ExitDialog(context){
     showDialog(context: (context), builder: (context){

       //----------methods for exit the app---------------
       _getOutOfApp(){
         if(Platform.isIOS){
           try{
             exit(0);
           }catch(e){
             print(e);
           }
         }else{
           try{
             SystemNavigator.pop();

           }catch(e){
             print(e);
           }
         }
       }
        //================================================

       //------------widget of exit dialog--------------------
       return Dialog(

         child: Container(
           height: 200,
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
             children: [
               Text("Are you Sure...!",
               style: TextStyle(
                 fontWeight: FontWeight.bold,
                 fontSize: 24,

               ),
               ),
               Row(
                 children: [
                   ElevatedButton(onPressed: ()=> _getOutOfApp(), 
                       child: Text("Yes")),
                   VerticalDivider(width: 40,),
                   
                   ElevatedButton(onPressed: ()=>Navigator.pop(context),
                       child: Text("No",
                         style: TextStyle(
                           fontWeight: FontWeight.bold,
                           fontSize: 24,

                         ),))
                 ],
               )
             ],
           ),
         ),
       );
       //================================================

     });
  }
  @override
  Widget build(BuildContext context) {
    return 
      WillPopScope(
        onWillPop: (){
          ExitDialog(context);
          return Future.value(false);
        },
        child: Scaffold(
        appBar: AppBar(title: const Text("Exit Dialog"),
          backgroundColor: Colors.blueAccent,
          titleTextStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24
          ),
        ),
            ),
      );
  }
}
