class CategoryDataModel {

  List<String>? data;
  int? status;

  CategoryDataModel({this.data, this.status});

  CategoryDataModel.fromJson(Map<String, dynamic> json) {

    data = json['data'].cast<String>();
    status = json['status'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = this.data;
    data['status'] = status;
    return data;

  }

}