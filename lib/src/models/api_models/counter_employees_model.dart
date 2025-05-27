class CounterEmployeesModel {

  List<Data>? data;
  int? status;

  CounterEmployeesModel({this.data, this.status});

  CounterEmployeesModel.fromJson(Map<String, dynamic> json) {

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
  bool? isShift;
  String? assignedTo;
  String? empId;
  String? ownerId;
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
        this.isShift,
        this.assignedTo,
        this.empId,
        this.ownerId,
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
    isShift = json['is_shift'];
    assignedTo = json['assigned_to'];
    empId = json['emp_id'];
    ownerId = json['owner_id'];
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
    data['is_shift'] = isShift;
    data['assigned_to'] = assignedTo;
    data['emp_id'] = empId;
    data['owner_id'] = ownerId;
    data['mobile'] = mobile;
    data['address'] = address;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}