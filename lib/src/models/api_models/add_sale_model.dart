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
        this.shift});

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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_details'] = this.productDetails;
    data['date'] = this.date;
    data['outlet_name'] = this.outletName;
    data['outlet_location'] = this.outletLocation;
    data['outlet_number'] = this.outletNumber;
    data['outlet_store_id'] = this.outletStoreId;
    data['cash'] = this.cash;
    data['balance'] = this.balance;
    data['total'] = this.total;
    data['shift'] = this.shift;
    return data;
  }
}
