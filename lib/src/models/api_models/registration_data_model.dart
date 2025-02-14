class RegistrationDataModel {

  String? name;
  String? email;
  String? password;
  String? type;
  dynamic image;

  RegistrationDataModel({this.name, this.email, this.password, this.type, this.image});

  RegistrationDataModel.fromJson(Map<String, dynamic> json) {

    name = json['name'];
    email = json['email'];
    password = json['password'];
    type = json['type'];
    image = json['image'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    data['type'] = type;
    data['image'] = image;
    return data;

  }

}