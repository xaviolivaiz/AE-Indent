class AdjustedProductsModel {

  List<Data>? data;
  int? status;

  AdjustedProductsModel({this.data, this.status});

  AdjustedProductsModel.fromJson(Map<String, dynamic> json) {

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

      data['data'] = this.data!.map((v) => v.toJson()).toList();

    }

    data['status'] = status;
    return data;

  }

}

class Data {

  int? id;
  String? outletName;
  String? price;
  String? name;
  String? empId;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.outletName,
        this.price,
        this.name,
        this.empId,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    outletName = json['outlet_name'];
    price = json['price'];
    name = json['name'];
    empId = json['emp_id'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['outlet_name'] = outletName;
    data['price'] = price;
    data['name'] = name;
    data['emp_id'] = empId;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}