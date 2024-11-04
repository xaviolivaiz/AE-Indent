class AddProductResponse {

  bool? status;
  Data? data;
  String? message;

  AddProductResponse({this.status, this.data, this.message});

  AddProductResponse.fromJson(Map<String, dynamic> json) {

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
  String? image;
  String? updated;
  String? created;

  Data(
      {this.id,
        this.name,
        this.price,
        this.details,
        this.image,
        this.updated,
        this.created});

  Data.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    price = json['price'];
    details = json['details'];
    image = json['image'];
    updated = json['updated'];
    created = json['created'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['price'] = price;
    data['details'] = details;
    data['image'] = image;
    data['updated'] = updated;
    data['created'] = created;
    return data;

  }

}