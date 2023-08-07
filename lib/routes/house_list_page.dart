import 'dart:convert';

import 'package:flukit/flukit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_demo/models/house_item_entity.dart';
import 'package:flutter_demo/widgets/house_list_item.dart';

class HouseListPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HouseListPageState();
}

class _HouseListPageState extends State<HouseListPage> {
  List<HouseItemEntity> tableData = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('房源列表'),
        ),
        backgroundColor: Color(0xfff5f5f5),
        body: RefreshIndicator(
          onRefresh: () async {
            Map<String, dynamic> map = jsonDecode(await rootBundle.loadString("jsons/house_list.json"));
            if (map["success"] == true) {
              List datas = map["data"]["esfs"]["data"];
              List<HouseItemEntity> models = datas.map((e) => HouseItemEntity.fromJson(e)).toList();
              setState(() {
                tableData = models;
              });
              return Future.value(true);
            } else {
              return Future.value(false);
            }
          },
          child: ListView.builder(
            itemCount: tableData.length,
            itemBuilder: (BuildContext ctx, int index) {
              return Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: HouseListItem(model: tableData[index]),
              );
            },
          ),
        ));
  }
}
