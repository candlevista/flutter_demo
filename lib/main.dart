import 'package:flutter/material.dart';
import 'package:flutter_demo/routes/form_page.dart';
import 'package:flutter_demo/routes/home_page.dart';
import 'package:flutter_demo/routes/house_list_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      initialRoute: "/",
      routes: {
        "/": (BuildContext context) => MyHomePage(title: "flutter demo"),
        "/house_list": (BuildContext context) => HouseListPage(),
        "/form": (BuildContext context) => FromPage(),
      },
    );
  }
}
