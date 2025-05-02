class PurchasedProductDetailModel {

  List<Data>? data;
  int? status;

  PurchasedProductDetailModel({this.data, this.status});

  PurchasedProductDetailModel.fromJson(Map<String, dynamic> json) {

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
  String? empId;
  String? outstanding;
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
        this.empId,
        this.updated,
        this.outstanding,
        this.created
      });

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
    empId = json['emp_id'];
    outstanding = json['outstanding'];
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
    data['shift'] = shift;
    data['total'] = total;
    data['cash'] = cash;
    data['date'] = date;
    data['balance'] = balance;
    data['outstanding'] = outstanding;
    data['emp_id'] = empId;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}