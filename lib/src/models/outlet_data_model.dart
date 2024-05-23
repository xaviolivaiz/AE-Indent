class OutletDataModel {

  String? id;
  String? name;
  String? mobile;
  String? products;

  OutletDataModel({this.id, this.name, this.mobile, this.products});

  OutletDataModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    products = json['products'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['mobile'] = mobile;
    data['products'] = products;
    return data;

  }

}