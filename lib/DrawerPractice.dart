import 'package:flutter/material.dart';
import 'package:newapp/SnacbarBluePrint.dart';

class DrawerPractice extends StatefulWidget {
  const DrawerPractice({super.key});

  @override
  State<DrawerPractice> createState() => _DrawerPracticeState();
}

class _DrawerPracticeState extends State<DrawerPractice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: const Text("Drawer Layout"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24
        ),
      ),

      drawer: const NavigationDrawer(),
    );
  }
}

    class NavigationDrawer extends StatelessWidget {
      const NavigationDrawer({super.key});

      @override
      Widget build(BuildContext context)=>
          Drawer(

            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [

                  buildHeader(context),
                buildMenuItems(context)
                ],
              ),
            ),
          );
      Widget buildHeader(BuildContext context)=> Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top,
        ),
      );

      Widget buildMenuItems(BuildContext context)=>
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Wrap(
                    runSpacing: 16,
                    children: [
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home_outlined),
              onTap: () {
                SnackBarBluePrint.show(context, "Clicked on Home");
                Navigator.pop(context);

              }
                   ),
            ListTile(
              title: Text("Favourite"),
              leading: Icon(Icons.favorite_border),
              onTap: () {
                SnackBarBluePrint.show(context, "Clicked on Favourite");
                Navigator.pop(context);

              }
                   ),
            ListTile(
              title: Text("Update"),
              leading: Icon(Icons.update),
              onTap: () {
                SnackBarBluePrint.show(context, "Clicked on update");
                Navigator.pop(context);

              }
                   ),
            ListTile(
              title: Text("Home"),
              leading: Icon(Icons.home_outlined),
              onTap: () {
                SnackBarBluePrint.show(context, "Clicked on Home");
                Navigator.pop(context);

              }
                   ),
            Divider(color: Colors.black54,),

            ListTile(
                title: Text("More"),
                leading: Icon(Icons.more_outlined),
                onTap: () {
                  SnackBarBluePrint.show(context, "Clicked for more apps");
                  Navigator.pop(context);

                }
            ),
            ListTile(
                title: Text("Share"),


                leading: Icon(Icons.share_outlined),
                onTap: () {
                  SnackBarBluePrint.show(context, "Clicked for sharing");
                  Navigator.pop(context);

                }
            ),
                ListTile(
                title: Text("Privacy Policy"),
                leading: Icon(Icons.privacy_tip_outlined),
                onTap: () {
                  SnackBarBluePrint.show(context, "Clicked for privacy policy");
                  Navigator.pop(context);

                }
            ),
                    ],
                  ),
          );
    }
