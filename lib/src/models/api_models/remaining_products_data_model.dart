class RemainingProductsDataModel {

  List<Data>? data;
  int? status;

  RemainingProductsDataModel({this.data, this.status});

  RemainingProductsDataModel.fromJson(Map<String, dynamic> json) {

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
  int? shift;
  String? imageUrl;
  String? productName;
  String? productPrice;
  String? productDetails;
  String? productCategory;
  String? quantity;
  String? maxQuantity;
  String? date;
  String? totalProductPrice;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.productId,
        this.shift,
        this.imageUrl,
        this.productName,
        this.productPrice,
        this.productDetails,
        this.productCategory,
        this.quantity,
        this.maxQuantity,
        this.date,
        this.totalProductPrice,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    productId = json['product_id'];
    shift = json['shift'];
    imageUrl = json['image_url'];
    productName = json['product_name'];
    productPrice = json['product_price'];
    productDetails = json['product_details'];
    productCategory = json['product_category'];
    quantity = json['quantity'];
    maxQuantity = json['max_quantity'];
    date = json['date'];
    totalProductPrice = json['total_product_price'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['product_id'] = productId;
    data['shift'] = shift;
    data['image_url'] = imageUrl;
    data['product_name'] = productName;
    data['product_price'] = productPrice;
    data['product_details'] = productDetails;
    data['product_category'] = productCategory;
    data['quantity'] = quantity;
    data['date'] = date;
    data['total_product_price'] = totalProductPrice;
    data['max_quantity'] = maxQuantity;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}