import 'package:flutter_demo/generated/json/base/json_convert_content.dart';
import 'package:flutter_demo/model/test1_entity.dart';

Test1Entity $Test1EntityFromJson(Map<String, dynamic> json) {
	final Test1Entity test1Entity = Test1Entity();
	final String? name = jsonConvert.convert<String>(json['name']);
	if (name != null) {
		test1Entity.name = name;
	}
	final String? email = jsonConvert.convert<String>(json['email']);
	if (email != null) {
		test1Entity.email = email;
	}
	final Test1Mother? mother = jsonConvert.convert<Test1Mother>(json['mother']);
	if (mother != null) {
		test1Entity.mother = mother;
	}
	final List<Test1Friends>? friends = jsonConvert.convertListNotNull<Test1Friends>(json['friends']);
	if (friends != null) {
		test1Entity.friends = friends;
	}
	return test1Entity;
}

Map<String, dynamic> $Test1EntityToJson(Test1Entity entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['name'] = entity.name;
	data['email'] = entity.email;
	data['mother'] = entity.mother.toJson();
	data['friends'] =  entity.friends.map((v) => v.toJson()).toList();
	return data;
}

Test1Mother $Test1MotherFromJson(Map<String, dynamic> json) {
	final Test1Mother test1Mother = Test1Mother();
	final String? name = jsonConvert.convert<String>(json['name']);
	if (name != null) {
		test1Mother.name = name;
	}
	final String? email = jsonConvert.convert<String>(json['email']);
	if (email != null) {
		test1Mother.email = email;
	}
	return test1Mother;
}

Map<String, dynamic> $Test1MotherToJson(Test1Mother entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['name'] = entity.name;
	data['email'] = entity.email;
	return data;
}

Test1Friends $Test1FriendsFromJson(Map<String, dynamic> json) {
	final Test1Friends test1Friends = Test1Friends();
	final String? name = jsonConvert.convert<String>(json['name']);
	if (name != null) {
		test1Friends.name = name;
	}
	final String? email = jsonConvert.convert<String>(json['email']);
	if (email != null) {
		test1Friends.email = email;
	}
	return test1Friends;
}

Map<String, dynamic> $Test1FriendsToJson(Test1Friends entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['name'] = entity.name;
	data['email'] = entity.email;
	return data;
}