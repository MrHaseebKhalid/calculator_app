import "dart:async";

import "package:calculator/buttons/buttons.dart";
import "package:calculator/utils/my_routes.dart";
import "package:calculator/widgets/drawer.dart";
import "package:calculator/widgets/text_feild.dart";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:velocity_x/velocity_x.dart";

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: 0.0,
          maxHeight: context.screenHeight,
          minWidth: 0.0,
          maxWidth: context.screenWidth,
        ),
        child: Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: 0,
            onTap: (value) {
              if (value == 1) {
                Timer(Duration(milliseconds: 500), () {
                  Navigator.pushNamed(context, MyRoutes.historyRoute);
                });
              }
            },
            elevation: 2.0,
            fixedColor: context.theme.dividerColor,
            selectedIconTheme: IconThemeData(size: 40.0),
            selectedLabelStyle: TextStyle(
              fontFamily: GoogleFonts.robotoMono.toString(),
              fontWeight: FontWeight.bold,
            ),
            unselectedIconTheme: IconThemeData(size: 30.0),
            unselectedLabelStyle: TextStyle(
              fontFamily: GoogleFonts.robotoMono.toString(),
              fontWeight: FontWeight.bold,
            ),
            backgroundColor: context.theme.shadowColor,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.calculate_outlined),
                label: "Calculator",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.history),
                label: "History",
              ),
            ],
          ),
          appBar: AppBar(title: Text("Calculator")),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [10.heightBox, MyTextFeild(), 15.heightBox, Buttons()],
          ).pLTRB(16, 12, 16, 8),
          drawer: MyDrawer(),
        ),
      ),
    );
  }
}
