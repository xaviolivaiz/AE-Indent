class OutletsPendingModel {

  List<Data>? data;
  int? status;

  OutletsPendingModel({this.data, this.status});

  OutletsPendingModel.fromJson(Map<String, dynamic> json) {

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
  String? outlet;
  String? pending;
  String? empId;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.outlet,
        this.pending,
        this.empId,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    outlet = json['outlet'];
    pending = json['pending'];
    empId = json['emp_id'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['outlet'] = outlet;
    data['pending'] = pending;
    data['emp_id'] = empId;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}