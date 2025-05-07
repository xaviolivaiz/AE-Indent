class UpdateEmployeeModel {

  int? id;
  String? name;
  String? email;
  String? password;
  dynamic image;
  String? type;
  String? empId;
  String? mobile;
  String? ownerId;
  String? address;
  bool? isShift;

  UpdateEmployeeModel({this.id, this.name, this.email, this.password, this.image, this.type, this.empId, this.mobile, this.address, this.ownerId});

  UpdateEmployeeModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    image = json['image'];
    type = json['type'];
    empId = json['emp_id'];
    mobile = json['mobile'];
    address = json['address'];
    ownerId = json['owner_id'];
    isShift = json['is_shift'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    data['image'] = image;
    data['type'] = type;
    data['emp_id'] = empId;
    data['mobile'] = mobile;
    data['address'] = address;
    data['owner_id'] = ownerId;
    data['is_shift'] = isShift;
    return data;

  }

}