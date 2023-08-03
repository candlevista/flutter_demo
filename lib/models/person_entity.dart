import 'package:flutter_demo/generated/json/base/json_field.dart';
import 'package:flutter_demo/generated/json/person_entity.g.dart';
import 'dart:convert';

@JsonSerializable()
class PersonEntity {
	late String name;
	late String email;
	late PersonMother mother;
	late List<PersonFriends> friends;

	PersonEntity();

	factory PersonEntity.fromJson(Map<String, dynamic> json) => $PersonEntityFromJson(json);

	Map<String, dynamic> toJson() => $PersonEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PersonMother {
	late String name;
	late String email;

	PersonMother();

	factory PersonMother.fromJson(Map<String, dynamic> json) => $PersonMotherFromJson(json);

	Map<String, dynamic> toJson() => $PersonMotherToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class PersonFriends {
	late String name;
	late String email;

	PersonFriends();

	factory PersonFriends.fromJson(Map<String, dynamic> json) => $PersonFriendsFromJson(json);

	Map<String, dynamic> toJson() => $PersonFriendsToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}