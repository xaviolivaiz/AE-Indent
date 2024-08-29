class AddProductResponse {
  bool? status;
  Data? data;
  String? message;

  AddProductResponse({this.status, this.data, this.message});

  AddProductResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['details'] = this.details;
    data['image'] = this.image;
    data['updated'] = this.updated;
    data['created'] = this.created;
    return data;
  }
}