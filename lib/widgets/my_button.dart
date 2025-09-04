import "package:flutter/material.dart";
import "package:velocity_x/velocity_x.dart";

class MyButton extends StatelessWidget {
  final String? symbol;
  final IconData? icon;
  final VoidCallback? press;
  final Color color;
  final double size;
  final Alignment alignment;

  const MyButton({
    super.key,
    this.symbol,
    this.icon,
    this.press,
    this.size = 22.0,
    required this.color,
    this.alignment = const Alignment(0, 0),
  });
  check() {
    if ((icon != null) && (symbol == null)) {
      return Icon(icon, size: size, weight: 30.0, color: Colors.white);
    } else if ((symbol != null) && (icon == null)) {
      return symbol!.text.size(size).bold.white.make();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: press,
      style: ButtonStyle(
        alignment: alignment,
        backgroundColor: WidgetStateProperty.all(color),
      ),
      child: check(),
    ).wh(85, 55).pLTRB(12,5,9,5);
  }
}
