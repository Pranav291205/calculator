// ignore: unused_import
import 'package:calculator/constants/colors.dart';
import 'package:calculator/provider/cal_provide.dart';
import 'package:calculator/screens/home_screen.dart';
// ignore: unused_import
import 'package:calculator/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(const CalculatorApp());
}
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CalculatorProvider(),
      child: MaterialApp(
        theme: ThemeData.dark(),
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
        ),
    );
  }
}

