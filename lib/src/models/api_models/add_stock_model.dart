class AddStockModel {

  int? productId;
  String? imageUrl;
  String? productName;
  String? productPrice;
  String? productDetails;
  String? productCategory;
  String? quantity;
  String? maximumQuantity;
  String? ownerId;

  AddStockModel(
      {this.productId,
        this.imageUrl,
        this.productName,
        this.productPrice,
        this.productDetails,
        this.productCategory,
        this.quantity,
        this.maximumQuantity,
        this.ownerId
      });

  AddStockModel.fromJson(Map<String, dynamic> json) {

    productId = json['product_id'];
    imageUrl = json['image_url'];
    productName = json['product_name'];
    productPrice = json['product_price'];
    productDetails = json['product_details'];
    productCategory = json['product_category'];
    quantity = json['quantity'];
    ownerId = json['owner_id'];
    maximumQuantity = json['max_quantity'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_id'] = productId;
    data['image_url'] = imageUrl;
    data['product_name'] = productName;
    data['product_price'] = productPrice;
    data['product_details'] = productDetails;
    data['product_category'] = productCategory;
    data['quantity'] = quantity;
    data['max_quantity'] = maximumQuantity;
    data['owner_id'] = ownerId;
    return data;

  }

}