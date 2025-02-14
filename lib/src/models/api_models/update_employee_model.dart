class UpdateEmployeeModel {

  int? id;
  String? name;
  String? email;
  String? password;
  dynamic image;
  String? type;

  UpdateEmployeeModel({this.id, this.name, this.email, this.password, this.image, this.type});

  UpdateEmployeeModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    image = json['image'];
    type = json['type'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    data['image'] = image;
    data['type'] = type;
    return data;

  }

}