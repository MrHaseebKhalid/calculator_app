import "dart:async";

import "package:calculator/backend/history.dart";
import "package:calculator/utils/my_routes.dart";
import "package:calculator/widgets/history_display.dart";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:velocity_x/velocity_x.dart";

class MyHistory extends StatefulWidget {
  const MyHistory({super.key});

  @override
  State<MyHistory> createState() => _MyNotesState();
}

class _MyNotesState extends State<MyHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (value) {
          if (value == 0) {
            Timer(Duration(milliseconds: 500), () {
              Navigator.pushNamed(context, MyRoutes.calculatorRoute);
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
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
        ],
      ),
      appBar: AppBar(
        title: "History".text.make(),
        actions: [
          PopupMenuButton(
            tooltip: "More Options",
            position: PopupMenuPosition.under,
            itemBuilder: (context) => [
              PopupMenuItem(
                height: 16.0,
                onTap: () {
                  History.removeAllHistory();
                  setState(() {});
                },
                child: Text("Delete All"),
              ),
            ],
          ),
          SizedBox(width: 12.0),
        ],
      ),
      body: HistoryDisplay(),
    );
  }
}
