class EmployeeDataModel {

  List<Data>? data;
  int? status;

  EmployeeDataModel({this.data, this.status});

  EmployeeDataModel.fromJson(Map<String, dynamic> json) {

    if (json['data'] != null) {

      data = <Data>[];

      json['data'].forEach((dynamic v) {

        data!.add(Data.fromJson(v));

      });

    }

    status = json['status'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};

    if (this.data != null) {

      data['data'] = this.data!.map((Data v) => v.toJson()).toList();

    }

    data['status'] = status;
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
  String? assignedTo;
  String? created;
  String? ownerId;
  bool? isShift;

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
        this.assignedTo,
        this.ownerId,
        this.updated,
        this.created,
        this.isShift
      });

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
    ownerId = json['owner_id'];
    assignedTo = json['assigned_to'];
    updated = json['updated'];
    created = json['created'];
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
    data['assigned_to'] = assignedTo;
    data['updated'] = updated;
    data['created'] = created;
    data['is_shift'] = isShift;
    return data;

  }

}