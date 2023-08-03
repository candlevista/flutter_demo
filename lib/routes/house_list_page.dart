import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HouseListPage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() => _HouseListPageState();
}

class _HouseListPageState extends State<HouseListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('房源列表'),
        )
    );
  }
}