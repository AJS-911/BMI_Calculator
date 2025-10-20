import 'package:bmi_calculator/constants.dart';
import 'package:bmi_calculator/input_page.dart';
import 'package:bmi_calculator/reusable_card.dart';
import 'package:flutter/material.dart';
import 'bottom_button.dart';

class ResultsPage extends StatelessWidget {

  final String bmiResult;
  final String resultText;
  final String interpretation;

  ResultsPage({required this.bmiResult,required this.interpretation,required this.resultText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('BMI CALCULATOR'),
        ),
        body: Column(
          children: [
            Expanded(
                child: Text(
              'Your Result',
              style: kTitleTextStyle,
            )),
            Expanded(
              child: ReusableCard(
                colour: kActiveCardColour,
                cardChild: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(resultText.toUpperCase(),
                    style: kResultTextStyle,
                    textAlign: TextAlign.center,)
                  ,Text(bmiResult,
                    style: kBmiTextStyle,
                    textAlign: TextAlign.center,),
                  Text(interpretation,
                  style: kBodyTextStyle,
                  textAlign: TextAlign.center,)],
                ),
              ),
              flex: 5,
            )
          ,BottomButton(buttonTitle: 'RE-CALCULATE', onPress: (){
            Navigator.pop(context);
            })],
        )
    );
  }
}
