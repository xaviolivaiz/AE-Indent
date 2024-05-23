class ProductDataModel {

  String? id;
  String? name;
  String? imageUrl;
  String? quantity;
  String? price;

  ProductDataModel({this.id, this.name, this.imageUrl, this.quantity, this.price});

  ProductDataModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    imageUrl = json['image_url'];
    quantity = json['quantity'];
    price = json['price'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image_url'] = imageUrl;
    data['quantity'] = quantity;
    data['price'] = price;
    return data;

  }

}