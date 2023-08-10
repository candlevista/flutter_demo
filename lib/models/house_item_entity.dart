import 'package:flutter_demo/generated/json/base/json_field.dart';
import 'package:flutter_demo/generated/json/house_item_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class HouseItemEntity {
	late double longitude;
	late String tgLocationId;
	late String orientation = '';
	late String fitment = '';
	late bool only = false;
	late String houseNumber = '';
	late String layoutId;
	late String recommendScore;
	late int layerHeight = 0;
	late String skWorkerId = '';
	late bool starHouseMark = false;
	late bool starHouseNew = false;
	late String sxWorkerId = '';
	late int isNearSubway = 0;
	late String specialTag = '';
	late String placeCode = '';
	late String placeName = '';
	late int recommendType = 0;
	late List<int> stationIds;
	late String comAlias = '';
	late String comName = '';
	late int residentialType = 0;
	late String tags = '';
	late bool tgHouse = false;
	late double latitude;
	late String remark = '';
	late String floorHeightString = '';
	late int room = 0;
	late String zrWorkerId = '';
	late bool dzt = false;
	late int layer = 0;
	late String nearbyTraffic = '';
	late String recommendReasons = '';
	late String lshfDistinctComment = '';
	late int referenceUnitPrice = 0;
	late String imageUrl = '';
	late int houseAge = 0;
	late String presentCommunityAveragePrice;
	late int buildingArea = 0;
	late int toilet = 0;
	late String ysWorkerId = '';
	late String houseType = '';
	late int isYzs = 0;
	late int leChoice = 0;
	late int salePrice = 0;
	late bool sunPan = false;
	late String zjReferenceWord = '';
	late int parlor = 0;
	late List<int> railIds;
	late bool mgs = false;
	late int dgId = 0;
	late String wqInfo;
	late int recentPriceChange = 0;
	late String completionDateString = '';
	late bool videoHouse = false;
	late int imageType = 0;
	late String tgType;
	late String budget;
	late int surfaceLayer = 0;
	late String guidePricePercentage;
	late int kitchen = 0;
	late bool vrHouse = false;
	late bool hasAlbum = false;
	late int isZzHouse = 0;
	late bool property = false;
	late bool qzt = false;
	late String furniture = '';
	late String rightType = '';
	late int star = 0;
	late String tgWorkerId = '';
	late String uniqueKey = '';
	late int saleStatus = 0;
	late int lupDate = 0;
	late int portal = 0;
	late String rightYear = '';
	late int comId = 0;
	late String compositionStr = '';
	late int isOutsideShow = 0;
	late String sellMark;
	late int referencePrice = 0;
	late String title = '';
	late String sign;
	late String referencePriceUrl = '';
	late String collected;
	late bool hasKey = false;
	late String areaCode = '';
	late bool sxHsl = false;
	late bool xqf = false;
	late String comAddress = '';
	late HouseItemAttributes attributes;
	late int completionDate = 0;
	late String basicPackage = '';
	late int hasElevator = 0;
	late bool meet = false;
	late int state = 0;
	late String lpWorkerId = '';
	late String propertyType = '';
	late String cityCode = '';
	late String areaName = '';
	late String djReferenceWord = '';
	late String fxWorkerId = '';
	late int indoorArea = 0;
	late int saleUnitPrice = 0;
	late int showOffer = 0;
	late String tgId;
	late int dpCount = 0;
	late String compareWithLastMonth;
	late int houseId = 0;
	late int sellRankScore = 0;
	late int deployDate = 0;
	late bool starHouse = false;
	late String cityName = '';
	late String compareWithCommunity;
	late String furnitureAndPackage = '';

	HouseItemEntity();

	factory HouseItemEntity.fromJson(Map<String, dynamic> json) => $HouseItemEntityFromJson(json);

	Map<String, dynamic> toJson() => $HouseItemEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class HouseItemAttributes {

	late String showTags = "";

	HouseItemAttributes();

	factory HouseItemAttributes.fromJson(Map<String, dynamic> json) => $HouseItemAttributesFromJson(json);

	Map<String, dynamic> toJson() => $HouseItemAttributesToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}