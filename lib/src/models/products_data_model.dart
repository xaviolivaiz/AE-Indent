class ProductsDataModel {

  List<Data>? data;

  ProductsDataModel({this.data});

  ProductsDataModel.fromJson(Map<String, dynamic> json) {

    if (json['data'] != null) {

      data = <Data>[];

      json['data'].forEach((dynamic v) {

        data!.add(Data.fromJson(v));

      });

    }

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};

    if (this.data != null) {

      data['data'] = this.data!.map((Data v) => v.toJson()).toList();

    }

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