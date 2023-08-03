import 'package:flutter_demo/generated/json/base/json_convert_content.dart';
import 'package:flutter_demo/models/person_entity.dart';

PersonEntity $PersonEntityFromJson(Map<String, dynamic> json) {
	final PersonEntity personEntity = PersonEntity();
	final String? name = jsonConvert.convert<String>(json['name']);
	if (name != null) {
		personEntity.name = name;
	}
	final String? email = jsonConvert.convert<String>(json['email']);
	if (email != null) {
		personEntity.email = email;
	}
	final PersonMother? mother = jsonConvert.convert<PersonMother>(json['mother']);
	if (mother != null) {
		personEntity.mother = mother;
	}
	final List<PersonFriends>? friends = jsonConvert.convertListNotNull<PersonFriends>(json['friends']);
	if (friends != null) {
		personEntity.friends = friends;
	}
	return personEntity;
}

Map<String, dynamic> $PersonEntityToJson(PersonEntity entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['name'] = entity.name;
	data['email'] = entity.email;
	data['mother'] = entity.mother.toJson();
	data['friends'] =  entity.friends.map((v) => v.toJson()).toList();
	return data;
}

PersonMother $PersonMotherFromJson(Map<String, dynamic> json) {
	final PersonMother personMother = PersonMother();
	final String? name = jsonConvert.convert<String>(json['name']);
	if (name != null) {
		personMother.name = name;
	}
	final String? email = jsonConvert.convert<String>(json['email']);
	if (email != null) {
		personMother.email = email;
	}
	return personMother;
}

Map<String, dynamic> $PersonMotherToJson(PersonMother entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['name'] = entity.name;
	data['email'] = entity.email;
	return data;
}

PersonFriends $PersonFriendsFromJson(Map<String, dynamic> json) {
	final PersonFriends personFriends = PersonFriends();
	final String? name = jsonConvert.convert<String>(json['name']);
	if (name != null) {
		personFriends.name = name;
	}
	final String? email = jsonConvert.convert<String>(json['email']);
	if (email != null) {
		personFriends.email = email;
	}
	return personFriends;
}

Map<String, dynamic> $PersonFriendsToJson(PersonFriends entity) {
	final Map<String, dynamic> data = <String, dynamic>{};
	data['name'] = entity.name;
	data['email'] = entity.email;
	return data;
}