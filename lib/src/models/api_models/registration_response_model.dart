class RegistrationResponseModel {

  bool? status;
  Data? data;
  String? message;

  RegistrationResponseModel({this.status, this.data, this.message});

  RegistrationResponseModel.fromJson(Map<String, dynamic> json) {

    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;

    if (this.data != null) {

      data['data'] = this.data!.toJson();

    }

    data['message'] = message;
    return data;

  }

}

class Data {

  int? id;
  String? name;
  String? email;
  String? password;
  String? image;
  String? type;
  String? empId;
  String? mobile;
  String? address;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.name,
        this.email,
        this.password,
        this.image,
        this.type,
        this.empId,
        this.mobile,
        this.address,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    image = json['image'];
    type = json['type'];
    empId = json['emp_id'];
    mobile = json['mobile'];
    address = json['address'];
    updated = json['updated'];
    created = json['created'];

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
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}