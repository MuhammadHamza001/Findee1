import 'package:flutter/material.dart';

class lostHumans extends StatefulWidget {
  const lostHumans({Key? key}) : super(key: key);

  @override
  State<lostHumans> createState() => _lostHumansState();
}

class _lostHumansState extends State<lostHumans> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lost Humans'),

      ),
    );
  }

}
