import 'package:flutter_demo/generated/json/base/json_field.dart';
import 'package:flutter_demo/generated/json/test1_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class Test1Entity {
	late String name;
	late String email;
	late Test1Mother mother;
	late List<Test1Friends> friends;
	late String ddg;

	Test1Entity();

	factory Test1Entity.fromJson(Map<String, dynamic> json) => $Test1EntityFromJson(json);

	Map<String, dynamic> toJson() => $Test1EntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class Test1Mother {
	late String name;
	late String email;

	Test1Mother();

	factory Test1Mother.fromJson(Map<String, dynamic> json) => $Test1MotherFromJson(json);

	Map<String, dynamic> toJson() => $Test1MotherToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class Test1Friends {
	late String name;
	late String email;

	Test1Friends();

	factory Test1Friends.fromJson(Map<String, dynamic> json) => $Test1FriendsFromJson(json);

	Map<String, dynamic> toJson() => $Test1FriendsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}