class AdjustPriceResponseModel {

  bool? status;
  Data? data;
  String? message;

  AdjustPriceResponseModel({this.status, this.data, this.message});

  AdjustPriceResponseModel.fromJson(Map<String, dynamic> json) {

    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['outlet_name'] = this.outletName;
    data['price'] = this.price;
    data['name'] = this.name;
    data['emp_id'] = this.empId;
    data['updated'] = this.updated;
    data['created'] = this.created;
    return data;
  }
}
