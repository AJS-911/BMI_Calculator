import 'dart:async';
import 'results_page.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'reusable_card.dart';
import 'icon_content.dart';
import 'constants.dart';
import 'bottom_button.dart';
import 'calculator_brain.dart';

enum Gender { male, female }

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Color maleCardColour = kInactiveCardColour;
  Color femaleCardColour = kInactiveCardColour;
  late Gender selectedGender;
  int height = 180;
  int weight = 70;
  int age = 40;

  void updateColour(Gender gender) {
    setState(() {
      selectedGender = gender;
      maleCardColour =
          gender == Gender.male ? kActiveCardColour : kInactiveCardColour;
      femaleCardColour =
          gender == Gender.female ? kActiveCardColour : kInactiveCardColour;
    });
  }

  Timer? _timer;

  void _startDecreasingAge() {
    _timer = Timer.periodic(Duration(milliseconds: 75), (timer) {
      setState(() {
        age = age - 1;
      });
    });
  }

  void _stopDecreasingAge() {
    _timer?.cancel();
  }

  void _startIncreasingAge() {
    _timer = Timer.periodic(Duration(milliseconds: 75), (timer) {
      setState(() {
        age = age + 1;
      });
    });
  }

  void _stopIncreasingAge() {
    _timer?.cancel();
  }

  void _startDecreasingWeight() {
    _timer = Timer.periodic(Duration(milliseconds: 75), (timer) {
      setState(() {
        weight = weight - 1;
      });
    });
  }

  void _stopDecreasingWeight() {
    _timer?.cancel();
  }

  void _startIncreasingWeight() {
    _timer = Timer.periodic(Duration(milliseconds: 75), (timer) {
      setState(() {
        weight = weight + 1;
      });
    });
  }

  void _stopIncreasingWeight() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI CALCULATOR'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: ReusableCard(
                    colour: maleCardColour,
                    cardChild: IconContent(icon: Icons.male, label: 'MALE'),
                    onPress: () {
                      updateColour(Gender.male);
                    },
                  ),
                ),
                Expanded(
                  child: ReusableCard(
                    colour: femaleCardColour,
                    cardChild: IconContent(icon: Icons.female, label: 'FEMALE'),
                    onPress: () {
                      updateColour(Gender.female);
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ReusableCard(
              colour: kActiveCardColour,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Text(
                      'HEIGHT',
                      style: kLabelTextStyle,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(height.toString(), style: kNumberTextStyle),
                      Text('cm', style: kLabelTextStyle)
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 15),
                      overlayShape: RoundSliderOverlayShape(overlayRadius: 25),
                      thumbColor: Color(0xFFEB1555),
                      overlayColor: Color(0x29EB1555),
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: Color(0xFF8D8E98),
                    ),
                    child: Slider(
                      value: height.toDouble(),
                      onChanged: (double newValue) {
                        setState(() {
                          height = newValue.round();
                        });
                      },
                      min: 100,
                      max: 230,
                    ),
                  )
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: ReusableCard(
                    colour: kActiveCardColour,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'WEIGHT',
                          style: kLabelTextStyle,
                        ),
                        Text(
                          weight.toString(),
                          style: kNumberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onLongPress: _startDecreasingWeight,
                              onLongPressUp: _stopDecreasingWeight,
                              child: FloatingActionButton.small(
                                onPressed: () {
                                  setState(() {
                                    weight = weight - 1;
                                  });
                                },
                                child: Icon(Icons.remove),
                                shape: CircleBorder(),
                                backgroundColor: Color(0xFF4C4F5E),
                                foregroundColor: Colors.white,
                              ),
                            ),
                            GestureDetector(
                              onLongPress: _startIncreasingWeight,
                              onLongPressUp: _stopIncreasingWeight,
                              child: FloatingActionButton.small(
                                onPressed: () {
                                  setState(() {
                                    weight = weight + 1;
                                  });
                                },
                                child: Icon(Icons.add),
                                shape: CircleBorder(),
                                backgroundColor: Color(0xFF4C4F5E),
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ReusableCard(
                    colour: kActiveCardColour,
                    cardChild: Column(
                      children: [
                        Text(
                          'AGE',
                          style: kLabelTextStyle,
                        ),
                        Text(
                          age.toString(),
                          style: kNumberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onLongPress: _startDecreasingAge,
                              onLongPressUp: _stopDecreasingAge,
                              child: FloatingActionButton.small(
                                onPressed: () {
                                  setState(() {
                                    age = age - 1;
                                  });
                                },
                                child: Icon(Icons.remove),
                                shape: CircleBorder(),
                                backgroundColor: Color(0xFF4C4F5E),
                                foregroundColor: Colors.white,
                              ),
                            ),
                            GestureDetector(
                              onLongPress: _startIncreasingAge,
                              onLongPressUp: _stopIncreasingAge,
                              child: FloatingActionButton.small(
                                onPressed: () {
                                  setState(() {
                                    age = age + 1;
                                  });
                                },
                                child: Icon(Icons.add),
                                shape: CircleBorder(),
                                backgroundColor: Color(0xFF4C4F5E),
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          BottomButton(
              buttonTitle: 'CALCULATE',
              onPress: () {
                CalculatorBrain calc =
                    CalculatorBrain(height: height, weight: weight);

                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return ResultsPage(
                    bmiResult: calc.calculateBMI(),
                    resultText: calc.getResult(),
                    interpretation: calc.getInterpretation(),
                  );
                }));
              })
        ],
      ),
    );
  }
}
