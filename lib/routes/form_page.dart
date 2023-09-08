import 'dart:io';

import 'package:date_format/date_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import '../generated/r.dart';

class FromPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => FromPageState();
}

class FromPageState extends State<FromPage> {
  int selectedValue = 0;
  List<File> uploadWidget = [];
  DateTime? selectedDate;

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
          if (this.selectedValue == 1) ...[
            getSelectView(),
            Divider(
              height: 1,
              color: Color(0xE7E7E7FF),
            ),
          ],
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
            style: TextStyle(
                fontSize: 15,
                color: Color(0xFF000000),
                fontWeight: selected ? FontWeight.bold : FontWeight.normal),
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
            Text('文字描述'),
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('上传附件'),
                Text('(${uploadWidget.length}/5)'),
              ],
            ),
            SizedBox(
              width: 20,
            ),
            Flexible(
                child: Wrap(
                  spacing: 20,
                  runSpacing: 14,
                  children: [
                    for (var value in uploadWidget)
                      (Stack(
                        clipBehavior: Clip.none,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  uploadWidget.remove(value);
                                });
                              },
                              child: Image.file(
                                value,
                                width: 72,
                                height: 72,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            right: -7,
                            top: -7,
                            width: 18,
                            height: 18,
                            child: Image.asset(R.imageClose),
                          ),
                        ],
                      )),
                    if (uploadWidget.length < 5)
                      GestureDetector(
                        onTap: () {
                          showSheet();
                        },
                        child: Image.asset(R.imageAddFile),
                      )
                  ],
                )),
          ],
        ),
      ),
    );
  }

  showSheet() async {
    int i = await showDialog(
        context: context,
        builder: (buildContext) {
          return SimpleDialog(
            title: null,
            children: <Widget>[
              SimpleDialogOption(
                onPressed: () {
                  // 返回1
                  Navigator.pop(context, 1);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: const Text('拍摄'),
                ),
              ),
              SimpleDialogOption(
                onPressed: () {
                  // 返回2
                  Navigator.pop(context, 2);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: const Text('相册'),
                ),
              ),
            ],
          );
        });

    if (i == 1) {
      cameraAction();
    } else {
      albumAction();
    }
  }

  cameraAction() async {
    final AssetEntity? entity = await CameraPicker.pickFromCamera(context);
    if (entity == null) return;
    File? imgFile = await entity.file;
    if (imgFile == null) return;
    setState(() {
      uploadWidget.add(imgFile);
    });
  }

  albumAction() async {
    if (uploadWidget.length >= 5) return;
    int maxCount = 5 - uploadWidget.length;
    final List<AssetEntity>? entitys = await AssetPicker.pickAssets(context,
        pickerConfig: AssetPickerConfig(maxAssets: maxCount));
    if (entitys == null) return;

    List<File> chooseImagesPath = [];
    //遍历
    for (var entity in entitys) {
      File? imgFile = await entity.file;
      if (imgFile != null) {
        chooseImagesPath.add(imgFile);
      }
    }
    setState(() {
      uploadWidget.addAll(chooseImagesPath);
    });
  }

  Widget getSelectView() {
    return GestureDetector(
      onTap: () {
        showDateAction();
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          children: [
            Text('选择日期'),
            SizedBox(
              width: 20,
            ),
            Expanded(
                child: Text(
                  this.selectedDate == null ? '请选择日期' : formatDate(this.selectedDate!, [yyyy, '-', mm, '-', dd]),
                  style: TextStyle(color: this.selectedDate == null
                      ? Color(0xff999999)
                      : Color(0xff333333)),
                )),
            Image.asset(R.imageRightArrow),
          ],
        ),
      ),
    );
  }

  showDateAction() async {
    DateTime? date = await showDatePicker(context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.parse('2023-08-27'),
        lastDate: DateTime.parse('2023-10-27'));
    if (date != null) {
      setState(() {
        this.selectedDate = date;
      });
    }
  }
}
