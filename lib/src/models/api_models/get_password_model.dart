class GetPasswordModel {

  Data? data;
  int? status;

  GetPasswordModel({this.data, this.status});

  GetPasswordModel.fromJson(Map<String, dynamic> json) {

    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};

    if (this.data != null) {

      data['data'] = this.data!.toJson();

    }

    data['status'] = status;
    return data;

  }

}

class Data {

  int? id;
  String? type;
  String? password;
  String? updated;
  String? created;

  Data({this.id, this.type, this.password, this.updated, this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    type = json['type'];
    password = json['password'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['password'] = password;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}