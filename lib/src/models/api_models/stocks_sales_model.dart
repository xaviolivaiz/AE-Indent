class StocksSalesModel {

  List<Data>? data;
  int? status;

  StocksSalesModel({this.data, this.status});

  StocksSalesModel.fromJson(Map<String, dynamic> json) {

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
  String? productDetails;
  String? outletName;
  String? outletLocation;
  String? outletNumber;
  String? outletStoreId;
  String? total;
  String? cash;
  String? outstanding;
  String? balance;
  String? date;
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
        this.outstanding,
        this.balance,
        this.date,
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
    outstanding = json['outstanding'];
    balance = json['balance'];
    date = json['date'];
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
    data['outstanding'] = outstanding;
    data['balance'] = balance;
    data['date'] = date;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}