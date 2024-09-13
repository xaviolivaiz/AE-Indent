class RemainingProductsModel {

  List<Data>? data;
  int? status;

  RemainingProductsModel({this.data, this.status});

  RemainingProductsModel.fromJson(Map<String, dynamic> json) {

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
  int? shift;
  String? imageUrl;
  String? productName;
  String? productPrice;
  String? productDetails;
  String? productCategory;
  String? date;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.shift,
        this.imageUrl,
        this.productName,
        this.productPrice,
        this.productDetails,
        this.productCategory,
        this.date,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    shift = json['shift'];
    imageUrl = json['image_url'];
    productName = json['product_name'];
    productPrice = json['product_price'];
    productDetails = json['product_details'];
    productCategory = json['product_category'];
    date = json['date'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['shift'] = shift;
    data['image_url'] = imageUrl;
    data['product_name'] = productName;
    data['product_price'] = productPrice;
    data['product_details'] = productDetails;
    data['product_category'] = productCategory;
    data['date'] = date;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}