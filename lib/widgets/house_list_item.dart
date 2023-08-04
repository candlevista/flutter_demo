import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_demo/models/house_item_entity.dart';

class HouseListItem extends StatefulWidget {
  HouseListItem({Key? key, required this.model}) : super(key: key);

  HouseItemEntity model;

  @override
  State<StatefulWidget> createState() => _HouseListItemState();
}

class _HouseListItemState extends State<HouseListItem> {
  List<String> infos = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CachedNetworkImage(
          width: 109,
          height: 109,
          imageUrl: widget.model.imageUrl,
          placeholder: (context, str) =>
              Image.asset('image/default_house_img.png'),
        ),
        SizedBox(
          width: 10,
        ),
        Column(
          children: [
            // 标题
            Text(
              'data',
              maxLines: 2,
              style: TextStyle(
                  color: Color(0xFF333333),
                  fontSize: 14,
                  fontWeight: FontWeight.bold),
            ),
            // 标签
            Row(
              children: infos
                  .map((e) => Text(
                        e,
                        style:
                            TextStyle(fontSize: 12, color: Color(0xFF333333)),
                      ))
                  .toList(),
            ),
            // 距离地铁
            Text(
              'data',
              style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
            ),
            // 价格
            Text.rich(
              TextSpan(
                text: '参考价',
                style: TextStyle(fontSize: 11, color: Color(0xFFE03236)),
                children: [
                  TextSpan(
                    text: '1999',
                    style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFFE03236),
                        fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: '万',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFFE03236),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ]),
    );
  }
}
