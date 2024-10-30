class LoadProductsDataModel {
  List<Data>? data;
  int? status;

  LoadProductsDataModel({this.data, this.status});

  LoadProductsDataModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = this.status;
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
  int? quantity;
  int? maxQuantity;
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
    quantity = int.parse(json['quantity'].toString());
    maxQuantity = int.parse(json['max_quantity']);
    date = json['date'];
    totalProductPrice = json['total_product_price'];
    updated = json['updated'];
    created = json['created'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_id'] = this.productId;
    data['shift'] = this.shift;
    data['image_url'] = this.imageUrl;
    data['product_name'] = this.productName;
    data['product_price'] = this.productPrice;
    data['product_details'] = this.productDetails;
    data['product_category'] = this.productCategory;
    data['quantity'] = this.quantity;
    data['max_quantity'] = this.maxQuantity;
    data['date'] = this.date;
    data['total_product_price'] = this.totalProductPrice;
    data['updated'] = this.updated;
    data['created'] = this.created;
    return data;
  }
}
