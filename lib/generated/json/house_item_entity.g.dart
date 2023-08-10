import 'package:flutter_demo/generated/json/base/json_convert_content.dart';
import 'package:flutter_demo/models/house_item_entity.dart';

HouseItemEntity $HouseItemEntityFromJson(Map<String, dynamic> json) {
	final HouseItemEntity houseItemEntity = HouseItemEntity();
	final double? longitude = jsonConvert.convert<double>(json['longitude']);
	if (longitude != null) {
		houseItemEntity.longitude = longitude;
	}
	final String? tgLocationId = jsonConvert.convert<String>(json['tgLocationId']);
	if (tgLocationId != null) {
		houseItemEntity.tgLocationId = tgLocationId;
	}
	final String? orientation = jsonConvert.convert<String>(json['orientation']);
	if (orientation != null) {
		houseItemEntity.orientation = orientation;
	}
	final String? fitment = jsonConvert.convert<String>(json['fitment']);
	if (fitment != null) {
		houseItemEntity.fitment = fitment;
	}
	final bool? only = jsonConvert.convert<bool>(json['only']);
	if (only != null) {
		houseItemEntity.only = only;
	}
	final String? houseNumber = jsonConvert.convert<String>(json['houseNumber']);
	if (houseNumber != null) {
		houseItemEntity.houseNumber = houseNumber;
	}
	final String? layoutId = jsonConvert.convert<String>(json['layoutId']);
	if (layoutId != null) {
		houseItemEntity.layoutId = layoutId;
	}
	final String? recommendScore = jsonConvert.convert<String>(json['recommendScore']);
	if (recommendScore != null) {
		houseItemEntity.recommendScore = recommendScore;
	}
	final int? layerHeight = jsonConvert.convert<int>(json['layerHeight']);
	if (layerHeight != null) {
		houseItemEntity.layerHeight = layerHeight;
	}
	final String? skWorkerId = jsonConvert.convert<String>(json['skWorkerId']);
	if (skWorkerId != null) {
		houseItemEntity.skWorkerId = skWorkerId;
	}
	final bool? starHouseMark = jsonConvert.convert<bool>(json['starHouseMark']);
	if (starHouseMark != null) {
		houseItemEntity.starHouseMark = starHouseMark;
	}
	final bool? starHouseNew = jsonConvert.convert<bool>(json['starHouseNew']);
	if (starHouseNew != null) {
		houseItemEntity.starHouseNew = starHouseNew;
	}
	final String? sxWorkerId = jsonConvert.convert<String>(json['sxWorkerId']);
	if (sxWorkerId != null) {
		houseItemEntity.sxWorkerId = sxWorkerId;
	}
	final int? isNearSubway = jsonConvert.convert<int>(json['isNearSubway']);
	if (isNearSubway != null) {
		houseItemEntity.isNearSubway = isNearSubway;
	}
	final String? specialTag = jsonConvert.convert<String>(json['specialTag']);
	if (specialTag != null) {
		houseItemEntity.specialTag = specialTag;
	}
	final String? placeCode = jsonConvert.convert<String>(json['placeCode']);
	if (placeCode != null) {
		houseItemEntity.placeCode = placeCode;
	}
	final String? placeName = jsonConvert.convert<String>(json['placeName']);
	if (placeName != null) {
		houseItemEntity.placeName = placeName;
	}
	final int? recommendType = jsonConvert.convert<int>(json['recommendType']);
	if (recommendType != null) {
		houseItemEntity.recommendType = recommendType;
	}
	final List<int>? stationIds = jsonConvert.convertListNotNull<int>(json['stationIds']);
	if (stationIds != null) {
		houseItemEntity.stationIds = stationIds;
	}
	final String? comAlias = jsonConvert.convert<String>(json['comAlias']);
	if (comAlias != null) {
		houseItemEntity.comAlias = comAlias;
	}
	final String? comName = jsonConvert.convert<String>(json['comName']);
	if (comName != null) {
		houseItemEntity.comName = comName;
	}
	final int? residentialType = jsonConvert.convert<int>(json['residentialType']);
	if (residentialType != null) {
		houseItemEntity.residentialType = residentialType;
	}
	final String? tags = jsonConvert.convert<String>(json['tags']);
	if (tags != null) {
		houseItemEntity.tags = tags;
	}
	final bool? tgHouse = jsonConvert.convert<bool>(json['tgHouse']);
	if (tgHouse != null) {
		houseItemEntity.tgHouse = tgHouse;
	}
	final double? latitude = jsonConvert.convert<double>(json['latitude']);
	if (latitude != null) {
		houseItemEntity.latitude = latitude;
	}
	final String? remark = jsonConvert.convert<String>(json['remark']);
	if (remark != null) {
		houseItemEntity.remark = remark;
	}
	final String? floorHeightString = jsonConvert.convert<String>(json['floorHeightString']);
	if (floorHeightString != null) {
		houseItemEntity.floorHeightString = floorHeightString;
	}
	final int? room = jsonConvert.convert<int>(json['room']);
	if (room != null) {
		houseItemEntity.room = room;
	}
	final String? zrWorkerId = jsonConvert.convert<String>(json['zrWorkerId']);
	if (zrWorkerId != null) {
		houseItemEntity.zrWorkerId = zrWorkerId;
	}
	final bool? dzt = jsonConvert.convert<bool>(json['dzt']);
	if (dzt != null) {
		houseItemEntity.dzt = dzt;
	}
	final int? layer = jsonConvert.convert<int>(json['layer']);
	if (layer != null) {
		houseItemEntity.layer = layer;
	}
	final String? nearbyTraffic = jsonConvert.convert<String>(json['nearbyTraffic']);
	if (nearbyTraffic != null) {
		houseItemEntity.nearbyTraffic = nearbyTraffic;
	}
	final String? recommendReasons = jsonConvert.convert<String>(json['recommendReasons']);
	if (recommendReasons != null) {
		houseItemEntity.recommendReasons = recommendReasons;
	}
	final String? lshfDistinctComment = jsonConvert.convert<String>(json['lshfDistinctComment']);
	if (lshfDistinctComment != null) {
		houseItemEntity.lshfDistinctComment = lshfDistinctComment;
	}
	final int? referenceUnitPrice = jsonConvert.convert<int>(json['referenceUnitPrice']);
	if (referenceUnitPrice != null) {
		houseItemEntity.referenceUnitPrice = referenceUnitPrice;
	}
	final String? imageUrl = jsonConvert.convert<String>(json['imageUrl']);
	if (imageUrl != null) {
		houseItemEntity.imageUrl = imageUrl;
	}
	final int? houseAge = jsonConvert.convert<int>(json['houseAge']);
	if (houseAge != null) {
		houseItemEntity.houseAge = houseAge;
	}
	final String? presentCommunityAveragePrice = jsonConvert.convert<String>(json['presentCommunityAveragePrice']);
	if (presentCommunityAveragePrice != null) {
		houseItemEntity.presentCommunityAveragePrice = presentCommunityAveragePrice;
	}
	final int? buildingArea = jsonConvert.convert<int>(json['buildingArea']);
	if (buildingArea != null) {
		houseItemEntity.buildingArea = buildingArea;
	}
	final int? toilet = jsonConvert.convert<int>(json['toilet']);
	if (toilet != null) {
		houseItemEntity.toilet = toilet;
	}
	final String? ysWorkerId = jsonConvert.convert<String>(json['ysWorkerId']);
	if (ysWorkerId != null) {
		houseItemEntity.ysWorkerId = ysWorkerId;
	}
	final String? houseType = jsonConvert.convert<String>(json['houseType']);
	if (houseType != null) {
		houseItemEntity.houseType = houseType;
	}
	final int? isYzs = jsonConvert.convert<int>(json['isYzs']);
	if (isYzs != null) {
		houseItemEntity.isYzs = isYzs;
	}
	final int? leChoice = jsonConvert.convert<int>(json['leChoice']);
	if (leChoice != null) {
		houseItemEntity.leChoice = leChoice;
	}
	final int? salePrice = jsonConvert.convert<int>(json['salePrice']);
	if (salePrice != null) {
		houseItemEntity.salePrice = salePrice;
	}
	final bool? sunPan = jsonConvert.convert<bool>(json['sunPan']);
	if (sunPan != null) {
		houseItemEntity.sunPan = sunPan;
	}
	final String? zjReferenceWord = jsonConvert.convert<String>(json['zjReferenceWord']);
	if (zjReferenceWord != null) {
		houseItemEntity.zjReferenceWord = zjReferenceWord;
	}
	final int? parlor = jsonConvert.convert<int>(json['parlor']);
	if (parlor != null) {
		houseItemEntity.parlor = parlor;
	}
	final List<int>? railIds = jsonConvert.convertListNotNull<int>(json['railIds']);
	if (railIds != null) {
		houseItemEntity.railIds = railIds;
	}
	final bool? mgs = jsonConvert.convert<bool>(json['mgs']);
	if (mgs != null) {
		houseItemEntity.mgs = mgs;
	}
	final int? dgId = jsonConvert.convert<int>(json['dgId']);
	if (dgId != null) {
		houseItemEntity.dgId = dgId;
	}
	final String? wqInfo = jsonConvert.convert<String>(json['wqInfo']);
	if (wqInfo != null) {
		houseItemEntity.wqInfo = wqInfo;
	}
	final int? recentPriceChange = jsonConvert.convert<int>(json['recentPriceChange']);
	if (recentPriceChange != null) {
		houseItemEntity.recentPriceChange = recentPriceChange;
	}
	final String? completionDateString = jsonConvert.convert<String>(json['completionDateString']);
	if (completionDateString != null) {
		houseItemEntity.completionDateString = completionDateString;
	}
	final bool? videoHouse = jsonConvert.convert<bool>(json['videoHouse']);
	if (videoHouse != null) {
		houseItemEntity.videoHouse = videoHouse;
	}
	final int? imageType = jsonConvert.convert<int>(json['imageType']);
	if (imageType != null) {
		houseItemEntity.imageType = imageType;
	}
	final String? tgType = jsonConvert.convert<String>(json['tgType']);
	if (tgType != null) {
		houseItemEntity.tgType = tgType;
	}
	final String? budget = jsonConvert.convert<String>(json['budget']);
	if (budget != null) {
		houseItemEntity.budget = budget;
	}
	final int? surfaceLayer = jsonConvert.convert<int>(json['surfaceLayer']);
	if (surfaceLayer != null) {
		houseItemEntity.surfaceLayer = surfaceLayer;
	}
	final String? guidePricePercentage = jsonConvert.convert<String>(json['guidePricePercentage']);
	if (guidePricePercentage != null) {
		houseItemEntity.guidePricePercentage = guidePricePercentage;
	}
	final int? kitchen = jsonConvert.convert<int>(json['kitchen']);
	if (kitchen != null) {
		houseItemEntity.kitchen = kitchen;
	}
	final bool? vrHouse = jsonConvert.convert<bool>(json['vrHouse']);
	if (vrHouse != null) {
		houseItemEntity.vrHouse = vrHouse;
	}
	final bool? hasAlbum = jsonConvert.convert<bool>(json['hasAlbum']);
	if (hasAlbum != null) {
		houseItemEntity.hasAlbum = hasAlbum;
	}
	final int? isZzHouse = jsonConvert.convert<int>(json['isZzHouse']);
	if (isZzHouse != null) {
		houseItemEntity.isZzHouse = isZzHouse;
	}
	final bool? property = jsonConvert.convert<bool>(json['property']);
	if (property != null) {
		houseItemEntity.property = property;
	}
	final bool? qzt = jsonConvert.convert<bool>(json['qzt']);
	if (qzt != null) {
		houseItemEntity.qzt = qzt;
	}
	final String? furniture = jsonConvert.convert<String>(json['furniture']);
	if (furniture != null) {
		houseItemEntity.furniture = furniture;
	}
	final String? rightType = jsonConvert.convert<String>(json['rightType']);
	if (rightType != null) {
		houseItemEntity.rightType = rightType;
	}
	final int? star = jsonConvert.convert<int>(json['star']);
	if (star != null) {
		houseItemEntity.star = star;
	}
	final String? tgWorkerId = jsonConvert.convert<String>(json['tgWorkerId']);
	if (tgWorkerId != null) {
		houseItemEntity.tgWorkerId = tgWorkerId;
	}
	final String? uniqueKey = jsonConvert.convert<String>(json['uniqueKey']);
	if (uniqueKey != null) {
		houseItemEntity.uniqueKey = uniqueKey;
	}
	final int? saleStatus = jsonConvert.convert<int>(json['saleStatus']);
	if (saleStatus != null) {
		houseItemEntity.saleStatus = saleStatus;
	}
	final int? lupDate = jsonConvert.convert<int>(json['lupDate']);
	if (lupDate != null) {
		houseItemEntity.lupDate = lupDate;
	}
	final int? portal = jsonConvert.convert<int>(json['portal']);
	if (portal != null) {
		houseItemEntity.portal = portal;
	}
	final String? rightYear = jsonConvert.convert<String>(json['rightYear']);
	if (rightYear != null) {
		houseItemEntity.rightYear = rightYear;
	}
	final int? comId = jsonConvert.convert<int>(json['comId']);
	if (comId != null) {
		houseItemEntity.comId = comId;
	}
	final String? compositionStr = jsonConvert.convert<String>(json['compositionStr']);
	if (compositionStr != null) {
		houseItemEntity.compositionStr = compositionStr;
	}
	final int? isOutsideShow = jsonConvert.convert<int>(json['isOutsideShow']);
	if (isOutsideShow != null) {
		houseItemEntity.isOutsideShow = isOutsideShow;
	}
	final String? sellMark = jsonConvert.convert<String>(json['sellMark']);
	if (sellMark != null) {
		houseItemEntity.sellMark = sellMark;
	}
	final int? referencePrice = jsonConvert.convert<int>(json['referencePrice']);
	if (referencePrice != null) {
		houseItemEntity.referencePrice = referencePrice;
	}
	final String? title = jsonConvert.convert<String>(json['title']);
	if (title != null) {
		houseItemEntity.title = title;
	}
	final String? sign = jsonConvert.convert<String>(json['sign']);
	if (sign != null) {
		houseItemEntity.sign = sign;
	}
	final String? referencePriceUrl = jsonConvert.convert<String>(json['referencePriceUrl']);
	if (referencePriceUrl != null) {
		houseItemEntity.referencePriceUrl = referencePriceUrl;
	}
	final String? collected = jsonConvert.convert<String>(json['collected']);
	if (collected != null) {
		houseItemEntity.collected = collected;
	}
	final bool? hasKey = jsonConvert.convert<bool>(json['hasKey']);
	if (hasKey != null) {
		houseItemEntity.hasKey = hasKey;
	}
	final String? areaCode = jsonConvert.convert<String>(json['areaCode']);
	if (areaCode != null) {
		houseItemEntity.areaCode = areaCode;
	}
	final bool? sxHsl = jsonConvert.convert<bool>(json['sxHsl']);
	if (sxHsl != null) {
		houseItemEntity.sxHsl = sxHsl;
	}
	final bool? xqf = jsonConvert.convert<bool>(json['xqf']);
	if (xqf != null) {
		houseItemEntity.xqf = xqf;
	}
	final String? comAddress = jsonConvert.convert<String>(json['comAddress']);
	if (comAddress != null) {
		houseItemEntity.comAddress = comAddress;
	}
	final HouseItemAttributes? attributes = jsonConvert.convert<HouseItemAttributes>(json['attributes']);
	if (attributes != null) {
		houseItemEntity.attributes = attributes;
	}
	final int? completionDate = jsonConvert.convert<int>(json['completionDate']);
	if (completionDate != null) {
		houseItemEntity.completionDate = completionDate;
	}
	final String? basicPackage = jsonConvert.convert<String>(json['basicPackage']);
	if (basicPackage != null) {
		houseItemEntity.basicPackage = basicPackage;
	}
	final int? hasElevator = jsonConvert.convert<int>(json['hasElevator']);
	if (hasElevator != null) {
		houseItemEntity.hasElevator = hasElevator;
	}
	final bool? meet = jsonConvert.convert<bool>(json['meet']);
	if (meet != null) {
		houseItemEntity.meet = meet;
	}
	final int? state = jsonConvert.convert<int>(json['state']);
	if (state != null) {
		houseItemEntity.state = state;
	}
	final String? lpWorkerId = jsonConvert.convert<String>(json['lpWorkerId']);
	if (lpWorkerId != null) {
		houseItemEntity.lpWorkerId = lpWorkerId;
	}
	final String? propertyType = jsonConvert.convert<String>(json['propertyType']);
	if (propertyType != null) {
		houseItemEntity.propertyType = propertyType;
	}
	final String? cityCode = jsonConvert.convert<String>(json['cityCode']);
	if (cityCode != null) {
		houseItemEntity.cityCode = cityCode;
	}
	final String? areaName = jsonConvert.convert<String>(json['areaName']);
	if (areaName != null) {
		houseItemEntity.areaName = areaName;
	}
	final String? djReferenceWord = jsonConvert.convert<String>(json['djReferenceWord']);
	if (djReferenceWord != null) {
		houseItemEntity.djReferenceWord = djReferenceWord;
	}
	final String? fxWorkerId = jsonConvert.convert<String>(json['fxWorkerId']);
	if (fxWorkerId != null) {
		houseItemEntity.fxWorkerId = fxWorkerId;
	}
	final int? indoorArea = jsonConvert.convert<int>(json['indoorArea']);
	if (indoorArea != null) {
		houseItemEntity.indoorArea = indoorArea;
	}
	final int? saleUnitPrice = jsonConvert.convert<int>(json['saleUnitPrice']);
	if (saleUnitPrice != null) {
		houseItemEntity.saleUnitPrice = saleUnitPrice;
	}
	final int? showOffer = jsonConvert.convert<int>(json['showOffer']);
	if (showOffer != null) {
		houseItemEntity.showOffer = showOffer;
	}
	final String? tgId = jsonConvert.convert<String>(json['tgId']);
	if (tgId != null) {
		houseItemEntity.tgId = tgId;
	}
	final int? dpCount = jsonConvert.convert<int>(json['dpCount']);
	if (dpCount != null) {
		houseItemEntity.dpCount = dpCount;
	}
	final String? compareWithLastMonth = jsonConvert.convert<String>(json['compareWithLastMonth']);
	if (compareWithLastMonth != null) {
		houseItemEntity.compareWithLastMonth = compareWithLastMonth;
	}
	final int? houseId = jsonConvert.convert<int>(json['houseId']);
	if (houseId != null) {
		houseItemEntity.houseId = houseId;
	}
	final int? sellRankScore = jsonConvert.convert<int>(json['sellRankScore']);
	if (sellRankScore != null) {
		houseItemEntity.sellRankScore = sellRankScore;
	}
	final int? deployDate = jsonConvert.convert<int>(json['deployDate']);
	if (deployDate != null) {
		houseItemEntity.deployDate = deployDate;
	}
	final bool? starHouse = jsonConvert.convert<bool>(json['starHouse']);
	if (starHouse != null) {
		houseItemEntity.starHouse = starHouse;
	}
	final String? cityName = jsonConvert.convert<String>(json['cityName']);
	if (cityName != null) {
		houseItemEntity.cityName = cityName;
	}
	final String? compareWithCommunity = jsonConvert.convert<String>(json['compareWithCommunity']);
	if (compareWithCommunity != null) {
		houseItemEntity.compareWithCommunity = compareWithCommunity;
	}
	final String? furnitureAndPackage = jsonConvert.convert<String>(json['furnitureAndPackage']);
	if (furnitureAndPackage != null) {
		houseItemEntity.furnitureAndPackage = furnitureAndPackage;
	}
	return houseItemEntity;
}

Map<String, dynamic> $HouseItemEntityToJson(HouseItemEntity entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['longitude'] = entity.longitude;
	data['tgLocationId'] = entity.tgLocationId;
	data['orientation'] = entity.orientation;
	data['fitment'] = entity.fitment;
	data['only'] = entity.only;
	data['houseNumber'] = entity.houseNumber;
	data['layoutId'] = entity.layoutId;
	data['recommendScore'] = entity.recommendScore;
	data['layerHeight'] = entity.layerHeight;
	data['skWorkerId'] = entity.skWorkerId;
	data['starHouseMark'] = entity.starHouseMark;
	data['starHouseNew'] = entity.starHouseNew;
	data['sxWorkerId'] = entity.sxWorkerId;
	data['isNearSubway'] = entity.isNearSubway;
	data['specialTag'] = entity.specialTag;
	data['placeCode'] = entity.placeCode;
	data['placeName'] = entity.placeName;
	data['recommendType'] = entity.recommendType;
	data['stationIds'] =  entity.stationIds;
	data['comAlias'] = entity.comAlias;
	data['comName'] = entity.comName;
	data['residentialType'] = entity.residentialType;
	data['tags'] = entity.tags;
	data['tgHouse'] = entity.tgHouse;
	data['latitude'] = entity.latitude;
	data['remark'] = entity.remark;
	data['floorHeightString'] = entity.floorHeightString;
	data['room'] = entity.room;
	data['zrWorkerId'] = entity.zrWorkerId;
	data['dzt'] = entity.dzt;
	data['layer'] = entity.layer;
	data['nearbyTraffic'] = entity.nearbyTraffic;
	data['recommendReasons'] = entity.recommendReasons;
	data['lshfDistinctComment'] = entity.lshfDistinctComment;
	data['referenceUnitPrice'] = entity.referenceUnitPrice;
	data['imageUrl'] = entity.imageUrl;
	data['houseAge'] = entity.houseAge;
	data['presentCommunityAveragePrice'] = entity.presentCommunityAveragePrice;
	data['buildingArea'] = entity.buildingArea;
	data['toilet'] = entity.toilet;
	data['ysWorkerId'] = entity.ysWorkerId;
	data['houseType'] = entity.houseType;
	data['isYzs'] = entity.isYzs;
	data['leChoice'] = entity.leChoice;
	data['salePrice'] = entity.salePrice;
	data['sunPan'] = entity.sunPan;
	data['zjReferenceWord'] = entity.zjReferenceWord;
	data['parlor'] = entity.parlor;
	data['railIds'] =  entity.railIds;
	data['mgs'] = entity.mgs;
	data['dgId'] = entity.dgId;
	data['wqInfo'] = entity.wqInfo;
	data['recentPriceChange'] = entity.recentPriceChange;
	data['completionDateString'] = entity.completionDateString;
	data['videoHouse'] = entity.videoHouse;
	data['imageType'] = entity.imageType;
	data['tgType'] = entity.tgType;
	data['budget'] = entity.budget;
	data['surfaceLayer'] = entity.surfaceLayer;
	data['guidePricePercentage'] = entity.guidePricePercentage;
	data['kitchen'] = entity.kitchen;
	data['vrHouse'] = entity.vrHouse;
	data['hasAlbum'] = entity.hasAlbum;
	data['isZzHouse'] = entity.isZzHouse;
	data['property'] = entity.property;
	data['qzt'] = entity.qzt;
	data['furniture'] = entity.furniture;
	data['rightType'] = entity.rightType;
	data['star'] = entity.star;
	data['tgWorkerId'] = entity.tgWorkerId;
	data['uniqueKey'] = entity.uniqueKey;
	data['saleStatus'] = entity.saleStatus;
	data['lupDate'] = entity.lupDate;
	data['portal'] = entity.portal;
	data['rightYear'] = entity.rightYear;
	data['comId'] = entity.comId;
	data['compositionStr'] = entity.compositionStr;
	data['isOutsideShow'] = entity.isOutsideShow;
	data['sellMark'] = entity.sellMark;
	data['referencePrice'] = entity.referencePrice;
	data['title'] = entity.title;
	data['sign'] = entity.sign;
	data['referencePriceUrl'] = entity.referencePriceUrl;
	data['collected'] = entity.collected;
	data['hasKey'] = entity.hasKey;
	data['areaCode'] = entity.areaCode;
	data['sxHsl'] = entity.sxHsl;
	data['xqf'] = entity.xqf;
	data['comAddress'] = entity.comAddress;
	data['attributes'] = entity.attributes.toJson();
	data['completionDate'] = entity.completionDate;
	data['basicPackage'] = entity.basicPackage;
	data['hasElevator'] = entity.hasElevator;
	data['meet'] = entity.meet;
	data['state'] = entity.state;
	data['lpWorkerId'] = entity.lpWorkerId;
	data['propertyType'] = entity.propertyType;
	data['cityCode'] = entity.cityCode;
	data['areaName'] = entity.areaName;
	data['djReferenceWord'] = entity.djReferenceWord;
	data['fxWorkerId'] = entity.fxWorkerId;
	data['indoorArea'] = entity.indoorArea;
	data['saleUnitPrice'] = entity.saleUnitPrice;
	data['showOffer'] = entity.showOffer;
	data['tgId'] = entity.tgId;
	data['dpCount'] = entity.dpCount;
	data['compareWithLastMonth'] = entity.compareWithLastMonth;
	data['houseId'] = entity.houseId;
	data['sellRankScore'] = entity.sellRankScore;
	data['deployDate'] = entity.deployDate;
	data['starHouse'] = entity.starHouse;
	data['cityName'] = entity.cityName;
	data['compareWithCommunity'] = entity.compareWithCommunity;
	data['furnitureAndPackage'] = entity.furnitureAndPackage;
	return data;
}

HouseItemAttributes $HouseItemAttributesFromJson(Map<String, dynamic> json) {
	final HouseItemAttributes houseItemAttributes = HouseItemAttributes();
	final String? showTags = jsonConvert.convert<String>(json['showTags']);
	if (showTags != null) {
		houseItemAttributes.showTags = showTags;
	}
	return houseItemAttributes;
}

Map<String, dynamic> $HouseItemAttributesToJson(HouseItemAttributes entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['showTags'] = entity.showTags;
	return data;
}