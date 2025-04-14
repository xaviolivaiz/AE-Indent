class UpdateProductResponseModel {

  bool? status;
  Data? data;
  String? message;

  UpdateProductResponseModel({this.status, this.data, this.message});

  UpdateProductResponseModel.fromJson(Map<String, dynamic> json) {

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
  String? name;
  String? price;
  String? details;
  String? category;
  String? image;
  String? quantity;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.name,
        this.price,
        this.details,
        this.category,
        this.image,
        this.quantity,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    price = json['price'];
    details = json['details'];
    category = json['category'];
    image = json['image'];
    quantity = json['quantity'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['price'] = price;
    data['details'] = details;
    data['category'] = category;
    data['image'] = image;
    data['quantity'] = quantity;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}