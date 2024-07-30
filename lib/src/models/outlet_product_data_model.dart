class OutletProductsDataModel {

  String? date;
  String? location;
  String? id;
  String? shopName;
  String? productName;
  String? productQuantity;
  String? productPrice;

  OutletProductsDataModel(
      {this.date,
        this.location,
        this.id,
        this.shopName,
        this.productName,
        this.productQuantity,
        this.productPrice});

  OutletProductsDataModel.fromJson(Map<String, dynamic> json) {

    date = json['date'];
    location = json['location'];
    id = json['id'];
    shopName = json['shop_name'];
    productName = json['product_name'];
    productQuantity = json['product_quantity'];
    productPrice = json['product_price'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = data;
    data['location'] = location;
    data['id'] = id;
    data['shop_name'] = shopName;
    data['product_name'] = productName;
    data['product_quantity'] = productQuantity;
    data['product_price'] = productPrice;
    return data;

  }

}