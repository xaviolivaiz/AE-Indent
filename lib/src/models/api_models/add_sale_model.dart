class AddSaleModel {

  String? productDetails;
  String? date;
  String? outletName;
  String? outletLocation;
  String? outletNumber;
  String? outletStoreId;
  String? cash;
  String? balance;
  String? total;
  String? shift;
  String? empId;
  String? outstanding;

  AddSaleModel(
      {this.productDetails,
        this.date,
        this.outletName,
        this.outletLocation,
        this.outletNumber,
        this.outletStoreId,
        this.cash,
        this.balance,
        this.total,
        this.shift,
        this.outstanding,
      this.empId});

  AddSaleModel.fromJson(Map<String, dynamic> json) {

    productDetails = json['product_details'];
    date = json['date'];
    outletName = json['outlet_name'];
    outletLocation = json['outlet_location'];
    outletNumber = json['outlet_number'];
    outletStoreId = json['outlet_store_id'];
    cash = json['cash'];
    balance = json['balance'];
    total = json['total'];
    shift = json['shift'];
    empId = json['emp_id'];
    outstanding = json['outstanding'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_details'] = productDetails;
    data['date'] = date;
    data['outlet_name'] = outletName;
    data['outlet_location'] = outletLocation;
    data['outlet_number'] = outletNumber;
    data['outlet_store_id'] = outletStoreId;
    data['cash'] = cash;
    data['balance'] = balance;
    data['total'] = total;
    data['shift'] = shift;
    data['emp_id'] = empId;
    data['outstanding'] = outstanding;
    return data;

  }

}