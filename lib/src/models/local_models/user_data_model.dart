class UserDataModel {

  int? id;
  String? name;
  String? email;
  String? password;
  String? updated;
  String? created;

  UserDataModel(
      {this.id,
        this.name,
        this.email,
        this.password,
        this.updated,
        this.created});

  UserDataModel.fromJson(Map<dynamic, dynamic> json) {

    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<dynamic, dynamic> toJson() {

    final Map<dynamic, dynamic> data = <dynamic, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}