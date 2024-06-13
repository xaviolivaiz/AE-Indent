class OutletProductsDataModel {

  String? shopName;
  String? productName;
  String? productQuantity;
  String? productPrice;

  OutletProductsDataModel(
      {this.shopName,
        this.productName,
        this.productQuantity,
        this.productPrice});

  OutletProductsDataModel.fromJson(Map<String, dynamic> json) {

    shopName = json['shop_name'];
    productName = json['product_name'];
    productQuantity = json['product_quantity'];
    productPrice = json['product_price'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['shop_name'] = shopName;
    data['product_name'] = productName;
    data['product_quantity'] = productQuantity;
    data['product_price'] = productPrice;
    return data;

  }

}