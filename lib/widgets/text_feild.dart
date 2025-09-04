import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:velocity_x/velocity_x.dart";

class MyTextFeild extends StatefulWidget {
  static final TextEditingController firstNumber = TextEditingController();
  static final TextEditingController secondNumber = TextEditingController();
  const MyTextFeild({super.key});

  @override
  State<MyTextFeild> createState() => _MyTextFeildState();
}

class _MyTextFeildState extends State<MyTextFeild> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(

          margin: EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 2.0),
            borderRadius: BorderRadius.circular(12),
            color: context.theme.cardColor,
          ),
          child: TextFormField(
            controller: MyTextFeild.firstNumber,
            readOnly: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              
              errorBorder: InputBorder.none,
              enabledBorder:InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              labelText: "Input",
              labelStyle:  TextStyle(
                fontFamily: GoogleFonts.robotoMono.toString(),
                fontWeight: FontWeight.bold,
              ),
              hintText: "enter your input",
              hintStyle: TextStyle(
                fontFamily: GoogleFonts.robotoMono.toString(),

              ),
            ),
          ).pLTRB(20, 2, 20, 2),
        ),
        10.heightBox,
        Container(
          margin: EdgeInsets.symmetric( horizontal: 5.0),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 2.0),
            borderRadius: BorderRadius.circular(12),
            color: context.theme.cardColor,
          ),
          child: TextFormField(
            controller: MyTextFeild.secondNumber,
            readOnly: true,
            decoration: InputDecoration(
              errorBorder: InputBorder.none,
              enabledBorder:InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              labelText: "Result",
              labelStyle: TextStyle(
                fontFamily: GoogleFonts.robotoMono.toString(),
                fontWeight: FontWeight.bold,
              ),
              hintText: "your output",
              hintStyle: TextStyle(
                fontFamily: GoogleFonts.robotoMono.toString(),
              ),
            ),
          ).pLTRB(20, 2, 20, 2),
        ),
      ],
    );
  }
}
