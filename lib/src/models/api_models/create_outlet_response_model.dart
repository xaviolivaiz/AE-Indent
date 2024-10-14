class CreateOutletResponseModel {

  bool? status;
  Data? data;
  String? message;

  CreateOutletResponseModel({this.status, this.data, this.message});

  CreateOutletResponseModel.fromJson(Map<String, dynamic> json) {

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
  String? location;
  String? number;
  String? storeId;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.name,
        this.location,
        this.number,
        this.storeId,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    location = json['location'];
    number = json['number'];
    storeId = json['storeId'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['location'] = location;
    data['number'] = number;
    data['storeId'] = storeId;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}