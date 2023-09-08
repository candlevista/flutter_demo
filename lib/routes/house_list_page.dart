import 'dart:convert';

import 'package:flukit/flukit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_demo/models/house_item_entity.dart';
import 'package:flutter_demo/widgets/house_list_item.dart';

import '../generated/r.dart';

class HouseListPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HouseListPageState();
}

class _HouseListPageState extends State<HouseListPage> {
  List<HouseItemEntity> tableData = [];
  bool focus = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1), () {
      initDatas();
    });
  }

  void initDatas() async {
    Map<String, dynamic> map =
        jsonDecode(await rootBundle.loadString(R.jsonsHouseList));
    if (map["success"] == true) {
      List datas = map["data"]["esfs"]["data"];
      List<HouseItemEntity> models =
          datas.map((e) => HouseItemEntity.fromJson(e)).toList();
      setState(() {
        tableData = models;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('房源列表'),
        ),
        backgroundColor: Color(0xfff5f5f5),
        body: Stack(
          children: [
            if (this.tableData.length == 0)
              Center(
                child: CupertinoActivityIndicator(
                  radius: 20,
                ),
              ),
            RefreshIndicator(
              onRefresh: () async {
                Map<String, dynamic> map =
                    jsonDecode(await rootBundle.loadString(R.jsonsHouseList));
                if (map["success"] == true) {
                  List datas = map["data"]["esfs"]["data"];
                  List<HouseItemEntity> models =
                      datas.map((e) => HouseItemEntity.fromJson(e)).toList();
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
            ),
            Positioned(
              width: 46,
              height: 46,
              right: 16,
              bottom: 75,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    focus = !focus;
                  });
                },
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(23),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x33000000),
                        offset: Offset(0, 2), // 阴影与容器的距离
                        blurRadius: 8.0, // 高斯的标准偏差与盒子的形状卷积。
                        spreadRadius: 0.0, // 在应用模糊之前，框应该膨胀的量。
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(focus
                          ? R.imagesIconFocusRedHeart
                          : R.imagesMapFocusIcon),
                      Text(
                        '关注',
                        style:
                            TextStyle(fontSize: 10, color: Color(0xFF666666)),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ));
  }
}
