class UsersDataModel {

  String? email;
  String? id;
  String? name;
  String? password;
  String? type;
  String? deviceToken;

  UsersDataModel({this.email, this.id, this.name, this.password, this.type, this.deviceToken});

  UsersDataModel.fromJson(Map<String, dynamic> json) {

    email = json['email'];
    id = json['id'];
    name = json['name'];
    password = json['password'];
    type = json['type'];
    deviceToken = json['device_token'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['id'] = id;
    data['name'] = name;
    data['password'] = password;
    data['type'] = type;
    data['device_token'] = deviceToken;
    return data;

  }

}