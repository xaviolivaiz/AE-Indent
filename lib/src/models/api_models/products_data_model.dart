class ProductsDataModel {
  List<Data>? data;

  ProductsDataModel({this.data});

  ProductsDataModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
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
  int? quantity;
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
    quantity = int.parse(json['quantity'].toString());
    updated = json['updated'];
    created = json['created'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['details'] = this.details;
    data['category'] = this.category;
    data['image'] = this.image;
    data['quantity'] = this.quantity;
    data['updated'] = this.updated;
    data['created'] = this.created;
    return data;
  }
}
