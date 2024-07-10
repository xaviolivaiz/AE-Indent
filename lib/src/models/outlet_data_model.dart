class OutletDataModel {

  String? id;
  String? productId;
  String? name;
  String? mobile;
  String? cash;
  String? location;

  OutletDataModel({this.id, this.productId, this.name, this.mobile, this.cash, this.location});

  OutletDataModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    productId = json['product_id'];
    name = json['name'];
    mobile = json['mobile'];
    cash = json['balance'];
    location = json['location'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['product_id'] = productId;
    data['name'] = name;
    data['mobile'] = mobile;
    data['products'] = cash;
    data['location'] = location;
    return data;

  }

}