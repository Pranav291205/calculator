// ignore: unused_import
import 'package:calculator/constants/colors.dart';
import 'package:calculator/provider/cal_provide.dart';
import 'package:calculator/screens/data.dart';
// ignore: unused_import
import 'package:calculator/widgets/button.dart';
import 'package:calculator/widgets/cal_button.dart';
import 'package:calculator/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight= MediaQuery.sizeOf(context).height;
    final screenPadding = EdgeInsets.symmetric(horizontal: 25,vertical: 30);
    final decoration = BoxDecoration(
      color: Color.fromARGB(255, 61, 63, 68),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30))
    );
    return Consumer<CalculatorProvider>(
      builder: (context,provider,_) {
        return Scaffold(
            backgroundColor: Colors.black12,
            appBar: AppBar(
              title: const Text("Calculator App"),
              backgroundColor: Colors.black12),
            body: Column(
              children: [
                CustomTextField(
                  controller: provider.compController,),
                const Spacer(),
                Container(
                  height:screenHeight*0.6,
                  width: double.infinity,
                  padding: screenPadding,
                  decoration: decoration,
                  child: Column(children:[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        4,(index) => buttonList[index]),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        4,(index) => buttonList[index+4]),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        4,(index) => buttonList[index+8]),),
        
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  3,(index) => buttonList[index+12]),),
                                  const SizedBox(height:10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: List.generate(
                                  3,(index) => buttonList[index+15]),),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        CalculateButton(),
                      ],
                    )
                  ],
                  ),
                  
                  ),
              ],
          ),
        );
      }
    );
  }
}



