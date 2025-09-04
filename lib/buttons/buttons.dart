import "package:calculator/backend/display.dart";
import "package:calculator/widgets/my_button.dart";
import "package:flutter/material.dart";
import "package:velocity_x/velocity_x.dart";

class Buttons extends StatefulWidget {
  const Buttons({super.key});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    Color calcButtonsColor = context.theme.shadowColor;
    Color numButtonsColor = context.theme.focusColor;
    Color otherButtonsColor = context.theme.canvasColor;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyButton(
              symbol: "C",
              size: 27.0,
              color: otherButtonsColor,
              press: () {
                Display.addToHistory();
                Display.clearAll();
                setState(() {});
              },
            ),
            MyButton(
              icon: Icons.backspace_outlined,
              size: 25.0,
              color: otherButtonsColor,
              press: () {
                Display.addToHistory();
                Display.removeLastOne();
                setState(() {});
              },
            ),
            MyButton(
              symbol: "/",
              color: calcButtonsColor,
              press: () {
                Display.addValue("/");
                setState(() {});
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyButton(
              symbol: "+",
              color: calcButtonsColor,
              press: () {
                Display.addValue("+");
                setState(() {});
              },
            ),
            MyButton(
              symbol: "_",
              color: calcButtonsColor,
              alignment: Alignment(0, -0.6),
              press: () {
                Display.addValue("-");
                setState(() {});
              },
            ),
            MyButton(
              symbol: "x",
              color: calcButtonsColor,
              press: () {
                Display.addValue("x");
                setState(() {});
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyButton(
              symbol: "(",
              size: 18.0,
              color: otherButtonsColor,
              press: () {
                Display.addValue("(");
                setState(() {});
              },
            ),
            MyButton(
              symbol: ".",
              press: () {
                Display.addValue(".");
                setState(() {});
              },
              size: 30.0,
              alignment: Alignment(0, -0.9),
              color: otherButtonsColor,
            ),
            MyButton(
              symbol: ")",
              size: 18.0,
              color: otherButtonsColor,
              press: () {
                Display.addValue(")");
                setState(() {});
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyButton(
              color: numButtonsColor,
              symbol: "1",
              press: () {
                Display.addValue("1");
                setState(() {});
              },
            ),
            MyButton(
              color: numButtonsColor,
              symbol: "2",
              press: () {
                Display.addValue("2");
                setState(() {});
              },
            ),

            MyButton(
              color: numButtonsColor,
              symbol: "3",
              press: () {
                Display.addValue("3");
                setState(() {});
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyButton(
              color: numButtonsColor,
              symbol: "4",
              press: () {
                Display.addValue("4");
                setState(() {});
              },
            ),
            MyButton(
              color: numButtonsColor,
              symbol: "5",
              press: () {
                Display.addValue("5");
                setState(() {});
              },
            ),
            MyButton(
              color: numButtonsColor,
              symbol: "6",
              press: () {
                Display.addValue("6");
                setState(() {});
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyButton(
              color: numButtonsColor,
              symbol: "7",
              press: () {
                Display.addValue("7");
                setState(() {});
              },
            ),
            MyButton(
              color: numButtonsColor,
              symbol: "8",
              press: () {
                Display.addValue("8");
                setState(() {});
              },
            ),
            MyButton(
              color: numButtonsColor,
              symbol: "9",
              press: () {
                Display.addValue("9");
                setState(() {});
              },
            ),
          ],
        ),
        MyButton(
          color: numButtonsColor,
          symbol: "0",
          press: () {
            Display.addValue("0");
            setState(() {});
          },
        ),
      ],
    );
  }
}
