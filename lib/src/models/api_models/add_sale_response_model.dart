class AddSaleResponseModel {
  bool? status;
  Data? data;
  String? message;

  AddSaleResponseModel({this.status, this.data, this.message});

  AddSaleResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? productDetails;
  String? outletName;
  String? outletLocation;
  String? outletNumber;
  String? outletStoreId;
  String? total;
  String? cash;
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
        this.total,
        this.cash,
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
    total = json['total'];
    cash = json['cash'];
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
    data['total'] = this.total;
    data['cash'] = this.cash;
    data['balance'] = this.balance;
    data['updated'] = this.updated;
    data['created'] = this.created;
    return data;
  }
}
