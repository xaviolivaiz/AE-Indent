class SalesOutletDetailModel {

  List<Data>? data;
  int? status;

  SalesOutletDetailModel({this.data, this.status});

  SalesOutletDetailModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? id;
  String? productDetails;
  String? outletName;
  String? outletLocation;
  String? outletNumber;
  String? outletStoreId;
  int? shift;
  String? total;
  String? cash;
  String? date;
  String? balance;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.productDetails,
        this.outletName,
        this.outletLocation,
        this.outletNumber,
        this.outletStoreId,
        this.shift,
        this.total,
        this.cash,
        this.date,
        this.balance,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productDetails = json['product_details'];
    outletName = json['outlet_name'];
    outletLocation = json['outlet_location'];
    outletNumber = json['outlet_number'];
    outletStoreId = json['outlet_store_id'];
    shift = json['shift'];
    total = json['total'];
    cash = json['cash'];
    date = json['date'];
    balance = json['balance'];
    updated = json['updated'];
    created = json['created'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_details'] = this.productDetails;
    data['outlet_name'] = this.outletName;
    data['outlet_location'] = this.outletLocation;
    data['outlet_number'] = this.outletNumber;
    data['outlet_store_id'] = this.outletStoreId;
    data['shift'] = this.shift;
    data['total'] = this.total;
    data['cash'] = this.cash;
    data['date'] = this.date;
    data['balance'] = this.balance;
    data['updated'] = this.updated;
    data['created'] = this.created;
    return data;
  }
}