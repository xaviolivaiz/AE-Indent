class LoginResponseModel {

  bool? status;
  Data? data;
  String? message;

  LoginResponseModel({this.status, this.data, this.message});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {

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
  String? ownerId;
  String? mobile;
  String? address;
  bool? isShift;
  String? assignedTo;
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
        this.ownerId,
        this.mobile,
        this.address,
        this.isShift,
        this.assignedTo,
        this.updated,
        this.created
      });

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    email = json['email'];
    password = json['password'];
    image = json['image'];
    type = json['type'];
    empId = json['emp_id'];
    ownerId = json['owner_id'];
    mobile = json['mobile'];
    address = json['address'];
    isShift = json['is_shift'];
    assignedTo = json['assigned_to'];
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
    data['owner_id'] = ownerId;
    data['mobile'] = mobile;
    data['address'] = address;
    data['is_shift'] = isShift;
    data['assigned_to'] = assignedTo;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}