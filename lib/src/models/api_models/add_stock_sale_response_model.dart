class AddStockSaleResponseModel {

  bool? status;
  Data? data;
  String? message;

  AddStockSaleResponseModel({this.status, this.data, this.message});

  AddStockSaleResponseModel.fromJson(Map<String, dynamic> json) {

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

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_details'] = productDetails;
    data['outlet_name'] = outletName;
    data['outlet_location'] = outletLocation;
    data['outlet_number'] = outletNumber;
    data['outlet_store_id'] = outletStoreId;
    data['total'] = total;
    data['cash'] = cash;
    data['balance'] = balance;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}