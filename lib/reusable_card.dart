import 'package:flutter/material.dart';

class ReusableCard extends StatelessWidget {
  Color colour;
  final Widget? cardChild;
  final VoidCallback? onPress;

  ReusableCard({
    this.colour = Colors.grey,
    this.cardChild,
    this.onPress
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        child: cardChild,
        margin: EdgeInsets.all(7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: colour,
        ),
      ),
    );
  }
}
