class UserDataModel {

  int? id;
  String? name;
  String? email;
  String? password;
  String? image;
  String? type;
  String? empId;
  String? mobile;
  String? address;
  String? ownerId;
  bool? isShift;
  String? assignedTo;
  String? updated;
  String? created;

  UserDataModel(
      {this.id,
        this.name,
        this.email,
        this.password,
        this.image,
        this.type,
        this.empId,
        this.mobile,
        this.address,
        this.isShift,
        this.ownerId,
        this.assignedTo,
        this.updated,
        this.created});

  UserDataModel.fromJson(Map<dynamic, dynamic> json) {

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
    assignedTo = json['assigned_to'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<dynamic, dynamic> toJson() {

    final Map<dynamic, dynamic> data = <dynamic, dynamic>{};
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
    data['assigned_to'] = assignedTo;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}