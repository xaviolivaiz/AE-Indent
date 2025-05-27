class AddStockSaleModel {

  String? productDetails;
  String? outletName;
  String? outletLocation;
  String? outletNumber;
  String? outletStoreId;
  String? cash;
  String? balance;
  String? total;
  String? empId;
  String? outstanding;
  String? date;

  AddStockSaleModel(
      {this.productDetails,
        this.outletName,
        this.outletLocation,
        this.outletNumber,
        this.outletStoreId,
        this.cash,
        this.balance,
        this.total,
        this.outstanding,
      this.date,
        this.empId});

  AddStockSaleModel.fromJson(Map<String, dynamic> json) {

    productDetails = json['product_details'];
    outletName = json['outlet_name'];
    outletLocation = json['outlet_location'];
    outletNumber = json['outlet_number'];
    outletStoreId = json['outlet_store_id'];
    cash = json['cash'];
    balance = json['balance'];
    total = json['total'];
    empId = json['emp_id'];
    date = json['date'];
    outstanding = json['outstanding'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_details'] = productDetails;
    data['outlet_name'] = outletName;
    data['outlet_location'] = outletLocation;
    data['outlet_number'] = outletNumber;
    data['outlet_store_id'] = outletStoreId;
    data['cash'] = cash;
    data['balance'] = balance;
    data['total'] = total;
    data['emp_id'] = empId;
    data['date'] = date;
    data['outstanding'] = outstanding;
    return data;

  }

}