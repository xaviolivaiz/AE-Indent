class AdjustPriceModel {

  String? outletName;
  String? price;
  String? name;
  String? empId;

  AdjustPriceModel({this.outletName, this.price, this.name, this.empId});

  AdjustPriceModel.fromJson(Map<String, dynamic> json) {

    outletName = json['outlet_name'];
    price = json['price'];
    name = json['name'];
    empId = json['emp_id'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['outlet_name'] = outletName;
    data['price'] = price;
    data['name'] = name;
    data['emp_id'] = empId;
    return data;

  }

}