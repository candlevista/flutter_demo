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
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xffeeeeee)))),
            child: ListTile(
              title: const Text('房源列表'),
              onTap: () {
                Navigator.pushNamed(context, "/house_list");
              },
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xffeeeeee)))),
            child: ListTile(
              title: const Text('表单'),
              onTap: () {
                Navigator.pushNamed(context, "/form");
              },
            ),
          ),
        ],
      ),
    );
  }
}
