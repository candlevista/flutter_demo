import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../generated/r.dart';

class FromPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => FromPageState();
}

class FromPageState extends State<FromPage> {
  int selectedValue = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('表单'),
      ),
      body: ListView(
        children: [
          getFanKuiLeiXing(),
          Divider(
            height: 1,
            color: Color(0xE7E7E7FF),
          ),
        ],
      ),
    );
  }

  Widget getFanKuiLeiXing() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        children: [
          Text('反馈类型'),
          SizedBox(
            width: 20,
          ),
          getRadio(() {
            setState(() {
              selectedValue = 0;
            });
          }, '问题', selectedValue==0),
          SizedBox(
            width: 40,
          ),
          getRadio(() {
            setState(() {
              selectedValue = 1;
            });
          }, '建议', selectedValue==1),
        ],
      ),
    );
  }

  Widget getRadio(GestureTapCallback tap, String text, bool selected) {
    return GestureDetector(
      onTap: tap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(selected ? R.imagesCheckChoose : R.imagesCheckDefault),
          SizedBox(
            width: 5,
          ),
          Text(
            text,
            style: TextStyle(fontSize: 15, color: Color(0xFF000000)),
          ),
        ],
      ),
    );
  }

  Widget getWenZiMiaoShu() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: ,
    );
  }
}
