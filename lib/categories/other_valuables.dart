import 'package:flutter/material.dart';

class otherValuables extends StatefulWidget {
  const otherValuables({Key? key}) : super(key: key);

  @override
  State<otherValuables> createState() => _otherValuablesState();
}

class _otherValuablesState extends State<otherValuables> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar : AppBar(
        title: Text('Other Valuables'),

      ),
    );
  }
}


