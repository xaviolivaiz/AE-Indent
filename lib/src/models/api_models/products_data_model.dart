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
  String? category;
  String? image;
  int? quantity;
  String? updated;
  String? created;
  String? ownerId;

  Data(
      {this.id,
        this.name,
        this.price,
        this.details,
        this.category,
        this.image,
        this.quantity,
        this.updated,
        this.created,
        this.ownerId
      });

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
    ownerId = json['owner_id'];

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
    data['owner_id'] = ownerId;
    return data;

  }

}