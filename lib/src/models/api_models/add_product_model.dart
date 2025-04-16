class AddProductModel {

  String? name;
  String? price;
  String? details;
  dynamic image;
  String? category;
  String? quantity;
  String? ownerId;

  AddProductModel({this.name, this.price, this.details, this.image, this.category, this.quantity, this.ownerId});

  AddProductModel.fromJson(Map<String, dynamic> json) {

    name = json['name'];
    price = json['price'];
    details = json['details'];
    image = json['image'];
    category = json['category'];
    quantity = json['quantity'];
    ownerId = json['owner_id'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['price'] = price;
    data['details'] = details;
    data['image'] = image;
    data['category'] = category;
    data['quantity'] = quantity;
    data['owner_id'] = ownerId;
    return data;

  }

}