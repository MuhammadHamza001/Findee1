import 'package:flutter/material.dart';

class lostDocuments extends StatefulWidget {
  const lostDocuments({Key? key}) : super(key: key);

  @override
  State<lostDocuments> createState() => _lostDocumentsState();
}

class _lostDocumentsState extends State<lostDocuments> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar : AppBar(
        title: Text('Lost Documents'),

      ),
    );
  }
}
