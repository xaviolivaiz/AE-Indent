class CashDataModel {

  String? id;
  String? date;
  String? itemsCount;
  String? location;
  String? outletName;
  String? outstandingBalance;
  String? totalPrice;

  CashDataModel(
      {this.id,
        this.date,
        this.itemsCount,
        this.location,
        this.outletName,
        this.outstandingBalance,
        this.totalPrice});

  CashDataModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    date = json['date'];
    itemsCount = json['items_count'];
    location = json['location'];
    outletName = json['outlet_name'];
    outstandingBalance = json['outstanding_balance'];
    totalPrice = json['total_price'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['date'] = date;
    data['items_count'] = itemsCount;
    data['location'] = location;
    data['outlet_name'] = outletName;
    data['outstanding_balance'] = outstandingBalance;
    data['total_price'] = totalPrice;
    return data;

  }

}