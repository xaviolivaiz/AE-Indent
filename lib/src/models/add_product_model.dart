class AddProductModel {

  String? name;
  String? price;
  String? details;
  dynamic image;

  AddProductModel({this.name, this.price, this.details, this.image});

  AddProductModel.fromJson(Map<String, dynamic> json) {

    name = json['name'];
    price = json['price'];
    details = json['details'];
    image = json['image'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['price'] = price;
    data['details'] = details;
    data['image'] = image;
    return data;

  }

}