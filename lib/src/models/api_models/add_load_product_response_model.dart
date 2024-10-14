class AddLoadProductResponseModel {

  bool? status;
  Data? data;
  String? message;

  AddLoadProductResponseModel({this.status, this.data, this.message});

  AddLoadProductResponseModel.fromJson(Map<String, dynamic> json) {

    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;

    if (this.data != null) {

      data['data'] = this.data!.toJson();

    }

    data['message'] = message;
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