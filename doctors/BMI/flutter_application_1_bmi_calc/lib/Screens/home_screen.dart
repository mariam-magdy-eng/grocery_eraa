import 'package:flutter/material.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/Custom_App_Bar.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/Custome_gender.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/counter_cart_model.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/counter_cart_widget.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/custom_buttom.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/height_card.dart';
import 'package:flutter_application_1_bmi_calc/Screens/result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentHeight = 150;
  int weight = 60;
  int age = 26;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C2135),
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Expanded(
                    child: CustomeGender(
                      image: 'assets/male.png',
                      title: 'Male',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: CustomeGender(
                      image: 'assets/female.png',
                      title: 'Female',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              HeightCard(
                height: currentHeight,
                onChanged: (double newValue) {
                  setState(() {
                    currentHeight = newValue.round();
                  });
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: CounterCardWidget(
                      model: CounterCardModel(
                        title: 'Weight',
                        value: weight,
                        onIncrement: () {
                          setState(() {
                            weight++;
                          });
                        },
                        onDecrement: () {
                          setState(() {
                            if (weight > 1) weight--;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: CounterCardWidget(
                      model: CounterCardModel(
                        title: 'Age',
                        value: age,
                        onIncrement: () {
                          setState(() {
                            age++;
                          });
                        },
                        onDecrement: () {
                          setState(() {
                            if (age > 1) age--;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomButton(
                title: 'Calculate',
                onPressed: () {
                  double heightInMeters = currentHeight / 100;
                  double bmi = weight / (heightInMeters * heightInMeters);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultScreen(bmi: bmi),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
