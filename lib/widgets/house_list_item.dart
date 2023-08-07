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
  void initState() {
    if (widget.model.room > 0 || widget.model.parlor > 0) {
      infos.add(widget.model.room.toString() +
          '室' +
          widget.model.parlor.toString() +
          '厅');
    }
    if (widget.model.buildingArea > 0) {
      infos.add(widget.model.buildingArea.toString() + '㎡');
    }
    if (!widget.model.orientation.isEmpty) {
      infos.add(widget.model.orientation);
    }
    if (!widget.model.comName.isEmpty) {
      infos.add(widget.model.comName);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Color(0xfffffffff),
      ),
      padding: EdgeInsets.all(10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: CachedNetworkImage(
            width: 109,
            height: 109,
            imageUrl: widget.model.imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, str) =>
                Image.asset('images/default_house_img.png', fit: BoxFit.cover),
            errorWidget: (context, str, id) =>
                Image.asset('images/default_house_img.png', fit: BoxFit.cover),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 标题
              Text(
                widget.model.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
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
                              TextStyle(fontSize: 12, color: Color(0xFF333333))
                        ))
                    .toList()
              ),
              // 距离地铁
              Text(
                widget.model.nearbyTraffic,
                style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
              ),
              // 价格
              Text.rich(
                TextSpan(
                  text: '参考价',
                  style: TextStyle(fontSize: 11, color: Color(0xFFE03236)),
                  children: [
                    TextSpan(
                      text: widget.model.salePrice.toString(),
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
        ),
      ]),
    );
  }
}
