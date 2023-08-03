import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: ListView(
        itemExtent: 44,
        children: [
          ListTile(
            title: const Text('房源列表1'),
            onTap: () {
              Navigator.pushNamed(context, "/house_list");
            },
          ),
        ],
      ),
    );
  }
}
