import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../generated/r.dart';

class FromPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => FromPageState();
}

class FromPageState extends State<FromPage> {
  int selectedValue = 0;
  List<Widget> uploadWidget = [];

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
          getWenZiMiaoShu(),
          Divider(
            height: 1,
            color: Color(0xE7E7E7FF),
            indent: 16,
          ),
          getUploadImg(),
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
          }, '问题', selectedValue == 0),
          SizedBox(
            width: 40,
          ),
          getRadio(() {
            setState(() {
              selectedValue = 1;
            });
          }, '建议', selectedValue == 1),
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
    return Container(
      height: 209,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Stack(
          children: [
            Text('反馈类型'),
            Positioned(
              top: 0,
              left: 79,
              bottom: 0,
              right: 0,
              child: TextField(
                decoration: InputDecoration.collapsed(
                  border: InputBorder.none,
                  hintText: '请用5个字以上描述问题的详细情况，有助于我们快速帮您解决问题',
                  hintStyle: TextStyle(color: Color(0xFFBFBFBF), fontSize: 15),
                ),
                // FIXME: 没法修改计数器样式
                maxLength: 200,
                maxLines: 100,
                // keyboardType: TextInputType.multiline,
                // expands: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getUploadImg() {
    return Container(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('上传附件'),
                Text('(0/5)'),
              ],
            ),
            SizedBox(width: 20,),
            Wrap(
              children: [
                ...uploadWidget,
                if (uploadWidget.length < 5)
                  GestureDetector(
                    onTap: () {

                    },
                    child: Image.asset(R.imageAddFile),
                  )
              ],
            )
          ],
        ),
      ),
    );
  }
}
