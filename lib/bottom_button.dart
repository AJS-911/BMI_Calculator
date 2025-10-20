import 'package:flutter/material.dart';
import 'constants.dart';

class BottomButton extends StatelessWidget {
  String buttonTitle;
  final void Function()? onPress;

  BottomButton({required this.buttonTitle, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onPress,
      child: Container(
        height: kBottomContainerHeight,
        color: Color(kBottomContainerColour),
        child: Center(
          child: Text(
            buttonTitle,
            style: kLargeButtonTextStyle,
          ),
        ),
      ),
    );
  }
}
