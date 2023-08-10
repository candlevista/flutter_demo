
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FromPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => FromPageState();
}

class FromPageState extends State<FromPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('房源列表'),
      ),
      body: ListView(),
    );
  }
}