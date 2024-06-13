class ProductDataModel {

  String? id;
  String? name;
  String? imageUrl;
  String? quantity;
  String? price;
  String? stock;

  ProductDataModel({this.id, this.name, this.imageUrl, this.quantity, this.price, this.stock});

  ProductDataModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    imageUrl = json['image'];
    quantity = json['quantity'];
    price = json['price'];
    stock = json['stock'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = imageUrl;
    data['quantity'] = quantity;
    data['price'] = price;
    data['stock'] = stock;
    return data;

  }

}