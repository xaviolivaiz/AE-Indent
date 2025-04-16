class OutletsDataModel {

  List<Data>? data;
  int? status;

  OutletsDataModel({this.data, this.status});

  OutletsDataModel.fromJson(Map<String, dynamic> json) {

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
  String? location;
  String? number;
  String? storeId;
  String? updated;
  String? created;
  String? ownerId;

  Data(
      {this.id,
        this.name,
        this.location,
        this.number,
        this.storeId,
        this.updated,
        this.created,
        this.ownerId
      });

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    location = json['location'];
    number = json['number'];
    storeId = json['storeId'];
    ownerId = json['owner_id'];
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
    data['owner_id'] = ownerId;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}