import 'package:calculator/provider/cal_provide.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalculateButton extends StatelessWidget {
  const CalculateButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<CalculatorProvider>(context,listen:false).setValue("="),
      child: Container(
                      height: 160,
                      width: 70,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 151, 5, 5),
                        borderRadius: BorderRadius.circular(40)),
                        child:Center(child:Text("=",style: TextStyle(fontSize:32)))
                    ),
    );
  }
}