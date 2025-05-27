class RemainingStocksDataModel {

  List<Data>? data;
  int? status;

  RemainingStocksDataModel({this.data, this.status});

  RemainingStocksDataModel.fromJson(Map<String, dynamic> json) {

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
  String? productId;
  String? imageUrl;
  String? productName;
  String? productPrice;
  String? productDetails;
  String? productCategory;
  String? quantity;
  String? totalProductPrice;
  String? maxQuantity;
  String? ownerId;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.productId,
        this.imageUrl,
        this.productName,
        this.productPrice,
        this.productDetails,
        this.productCategory,
        this.quantity,
        this.totalProductPrice,
        this.maxQuantity,
        this.ownerId,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    productId = json['product_id'];
    imageUrl = json['image_url'];
    productName = json['product_name'];
    productPrice = json['product_price'];
    productDetails = json['product_details'];
    productCategory = json['product_category'];
    quantity = json['quantity'];
    totalProductPrice = json['total_product_price'];
    maxQuantity = json['max_quantity'];
    ownerId = json['owner_id'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_id'] = productId;
    data['image_url'] = imageUrl;
    data['product_name'] = productName;
    data['product_price'] = productPrice;
    data['product_details'] = productDetails;
    data['product_category'] = productCategory;
    data['quantity'] = quantity;
    data['total_product_price'] = totalProductPrice;
    data['max_quantity'] = maxQuantity;
    data['owner_id'] = ownerId;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}