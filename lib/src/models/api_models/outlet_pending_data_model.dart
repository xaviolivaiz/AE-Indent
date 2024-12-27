class OutletPendingDataModel {

  Data? data;
  int? status;

  OutletPendingDataModel({this.data, this.status});

  OutletPendingDataModel.fromJson(Map<String, dynamic> json) {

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
  String? outlet;
  String? pending;
  String? updated;
  String? created;

  Data({this.id, this.outlet, this.pending, this.updated, this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    outlet = json['outlet'];
    pending = json['pending'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['outlet'] = outlet;
    data['pending'] = pending;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}