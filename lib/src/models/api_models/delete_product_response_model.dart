class DeleteProductResponseModel {

  bool? status;
  String? message;

  DeleteProductResponseModel({this.status, this.message});

  DeleteProductResponseModel.fromJson(Map<String, dynamic> json) {

    status = json['status'];
    message = json['message'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    return data;

  }

}