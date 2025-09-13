import 'package:flutter/widgets.dart';
import 'package:function_tree/function_tree.dart';

class CalculatorProvider extends ChangeNotifier{
  final compController=TextEditingController();
  setValue(String value){
    String str=compController.text;

    switch(value)
    {
      case "C":
      compController.clear();
      break;
      case "DEL":
      compController.text=str.substring(0,str.length-1);
      break;
      case "*":
      compController.text +="*";
      break;
      case "=":
      compute();
      break;
      default:
      compController.text+=value;
    }
    compController.selection = TextSelection.fromPosition(TextPosition(offset: compController.text.length));
  }
  compute(){
    String text= compController.text;
    compController.text= text.interpret().toString();
  }
  @override
  void dispose() {
    super.dispose();
    compController.dispose();
  }
}