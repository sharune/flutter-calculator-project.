import 'dart:async';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  String input = '';
  String result = '0';

  final StreamController<String> resultStream =
      StreamController<String>.broadcast();

  void onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        input = '';
        result = '0';
      } else if (value == '=') {
        try {
          result = calculate(input);
          resultStream.add(result);
        } catch (e) {
          result = 'Error';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Invalid calculation')),
          );
        }
      } else {
        input = input + value;
      }
    });
  }

  String calculate(String exp) {
    try {
      if (exp.contains('+')) {
        var p = exp.split('+');
        return (double.parse(p[0]) + double.parse(p[1])).toString();
      }
      if (exp.contains('-')) {
        var p = exp.split('-');
        return (double.parse(p[0]) - double.parse(p[1])).toString();
      }
      if (exp.contains('*')) {
        var p = exp.split('*');
        return (double.parse(p[0]) * double.parse(p[1])).toString();
      }
      if (exp.contains('/')) {
        var p = exp.split('/');
        return (double.parse(p[0]) / double.parse(p[1])).toString();
      }
      throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Text Calculator'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          displayBox(),
          buttonRow(['7', '8', '9', '+']),
          buttonRow(['4', '5', '6', '-']),
          buttonRow(['1', '2', '3', '*']),
          buttonRow(['C', '0', '=', '/']),
          StreamBuilder<String>(
            stream: resultStream.stream,
            builder: (context, snapshot) {
              return Text(snapshot.data ?? '');
            },
          ),
        ],
      ),
    );
  }

  Widget displayBox() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(20),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(input, style: TextStyle(color: Colors.white70)),
          Text(result, style: TextStyle(color: Colors.white, fontSize: 30)),
        ],
      ),
    );
  }

  Widget buttonRow(List<String> values) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: values.map((v) => calcButton(v)).toList(),
    );
  }

  Widget calcButton(String text) {
    return Container(
      width: 70,
      height: 70,
      child: ElevatedButton(
        onPressed: () => onButtonPressed(text),
        child: Text(text),
      ),
    );
  }

  @override
  void dispose() {
    resultStream.close();
    super.dispose();
  }
}