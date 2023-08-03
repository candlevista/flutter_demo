class People {
  String? name;
  String? email;
  Mother? mother;
  List<Mother>? friends;

  People({this.name, this.email, this.mother, this.friends});

  People.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    mother =
    json['mother'] != null ? new Mother.fromJson(json['mother']) : null;
    if (json['friends'] != null) {
      friends = <Mother>[];
      json['friends'].forEach((v) {
        friends!.add(new Mother.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    if (this.mother != null) {
      data['mother'] = this.mother!.toJson();
    }
    if (this.friends != null) {
      data['friends'] = this.friends!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Mother {
  String? name;
  String? email;

  Mother({this.name, this.email});

  Mother.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    return data;
  }
}
