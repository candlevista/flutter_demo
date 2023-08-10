import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_demo/models/house_item_entity.dart';

import '../generated/r.dart';

class HouseListItem extends StatefulWidget {
  HouseListItem({Key? key, required this.model}) : super(key: key);

  HouseItemEntity model;

  @override
  State<StatefulWidget> createState() => _HouseListItemState();
}

class _HouseListItemState extends State<HouseListItem> {
  List<Widget> infos = [];
  List<Widget> tags = [];

  @override
  void initState() {
    setupInfos();
    setupTags();
    super.initState();
  }

  void setupInfos() {
    if (widget.model.room > 0 || widget.model.parlor > 0) {
      String text = widget.model.room.toString() +
          '室' +
          widget.model.parlor.toString() +
          '厅';
      infos.add(
          Text(text, style: TextStyle(fontSize: 12, color: Color(0xFF333333))));
    }
    if (widget.model.buildingArea > 0) {
      if (infos.length > 0) {
        infos.add(SizedBox(
          width: 0.5,
          height: 7,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Color(0xFFD4D4D4)),
          ),
        ));
      }
      String text = widget.model.buildingArea.toString() + '㎡';
      infos.add(
          Text(text, style: TextStyle(fontSize: 12, color: Color(0xFF333333))));
    }
    if (!widget.model.orientation.isEmpty) {
      if (infos.length > 0) {
        infos.add(SizedBox(
          width: 0.5,
          height: 7,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Color(0xFFD4D4D4)),
          ),
        ));
      }
      infos.add(Text(widget.model.orientation,
          style: TextStyle(fontSize: 12, color: Color(0xFF333333))));
    }
    if (!widget.model.comName.isEmpty) {
      if (infos.length > 0) {
        infos.add(SizedBox(
          width: 0.5,
          height: 7,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Color(0xFFD4D4D4)),
          ),
        ));
      }
      infos.add(Text(widget.model.comName,
          style: TextStyle(fontSize: 12, color: Color(0xFF333333))));
    }
  }

  void setupTags() {
    List<Color> colors = [Color(0xFFFE712D), Color(0xFFFF2C3E)];

    if (widget.model.starHouseNew || widget.model.starHouse) {
      Widget view = ClipRRect(
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(gradient: LinearGradient(colors: colors)),
          width: 50,
          height: 15,
          child: Text(
            '必卖好房',
            style: TextStyle(
                color: Color(0xffffffff),
                fontSize: 10,
                fontWeight: FontWeight.bold),
          ),
        ),
        borderRadius: BorderRadius.circular(2),
      );
      tags.add(view);
    }

    if (widget.model.recommendReasons.length > 0) {
      Widget view = ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Container(
          color: Color(0xFFE9F6F2),
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(R.imagesIconFocusDecline),
              Text(
                widget.model.recommendReasons,
                style: TextStyle(color: Color(0xFF418370), fontSize: 10),
              ),
            ],
          ),
        ),
      );
      tags.add(view);
    }

    if (widget.model.attributes.showTags.length > 0) {
      Widget view = ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Container(
          color: Color(0xFFE9F6F2),
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(R.imagesIconFocusDecline),
              Text(
                widget.model.attributes.showTags,
                style: TextStyle(color: Color(0xFF418370), fontSize: 10),
              ),
            ],
          ),
        ),
      );
      tags.add(view);
    }

    if (widget.model.tags.length > 0) {
      List<String> strs = widget.model.tags.split('@');
      strs.removeLast();
      List<Widget> views = strs.map((e) {
        return Container(
          decoration: BoxDecoration(
              color: Color(0xFFffffff),
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: Color(0xFFD4D4D4), width: 0.5)),
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          child: Text(
            e,
            style: TextStyle(color: Color(0xFF418370), fontSize: 10),
          ),
        );
      }).toList();
      tags.addAll(views);
    }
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
        _image(),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              Container(
                decoration: BoxDecoration(),
                padding: EdgeInsets.fromLTRB(0, 5, 0, 0),
                clipBehavior: Clip.hardEdge,
                height: 19,
                child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 5,
                    children: infos),
              ),
              // 距离地铁
              Visibility(
                visible: widget.model.nearbyTraffic.length > 0,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(0, 5, 0, 0),
                  child: Text(
                    widget.model.nearbyTraffic,
                    style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                  ),
                ),
              ),
              // 价格
              Padding(
                padding: EdgeInsets.fromLTRB(0, 4, 0, 0),
                child: Text.rich(
                  TextSpan(
                    text: '参考价',
                    style: TextStyle(fontSize: 11, color: Color(0xFFE03236), textBaseline: TextBaseline.ideographic),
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
              ),
              Container(
                padding: EdgeInsets.fromLTRB(0, 3, 0, 0),
                decoration: BoxDecoration(),
                clipBehavior: Clip.hardEdge,
                height: null,
                child: Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: tags,
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _image() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: CachedNetworkImage(
        width: 109,
        height: 109,
        imageUrl: widget.model.imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, str) =>
            Image.asset(R.imagesDefaultHouseImg, fit: BoxFit.cover),
        errorWidget: (context, str, id) =>
            Image.asset(R.imagesDefaultHouseImg, fit: BoxFit.cover),
      ),
    );
  }
}
