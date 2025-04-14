class UpdateProductModel {

  int? id;
  String? name;
  String? price;
  String? details;
  dynamic image;
  String? category;
  String? quantity;

  UpdateProductModel({this.id, this.name, this.price, this.details, this.image, this.category, this.quantity});

  UpdateProductModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    price = json['price'];
    details = json['details'];
    image = json['image'];
    category = json['category'];
    quantity = json['quantity'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['price'] = price;
    data['details'] = details;
    data['image'] = image;
    data['category'] = category;
    data['quantity'] = quantity;
    return data;

  }

}