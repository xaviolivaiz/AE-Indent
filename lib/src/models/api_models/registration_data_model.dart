class RegistrationDataModel {

  String? name;
  String? email;
  String? password;
  String? type;
  dynamic image;
  String? empId;
  String? mobile;
  String? ownerId;
  String? address;

  RegistrationDataModel({this.name, this.email, this.password, this.type, this.image, this.empId, this.mobile, this.address, this.ownerId});

  RegistrationDataModel.fromJson(Map<String, dynamic> json) {

    name = json['name'];
    email = json['email'];
    password = json['password'];
    type = json['type'];
    image = json['image'];
    empId = json['emp_id'];
    mobile = json['mobile'];
    address = json['address'];
    ownerId = json['owner_id'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    data['type'] = type;
    data['image'] = image;
    data['emp_id'] = empId;
    data['mobile'] = mobile;
    data['address'] = address;
    data['owner_id'] = ownerId;
    return data;

  }

}