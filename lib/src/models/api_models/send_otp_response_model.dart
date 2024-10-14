class SendOtpResponseModel {

  bool? status;
  int? data;
  String? message;

  SendOtpResponseModel({this.status, this.data, this.message});

  SendOtpResponseModel.fromJson(Map<String, dynamic> json) {

    status = json['status'];
    data = json['data'];
    message = json['message'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['data'] = this.data;
    data['message'] = message;
    return data;

  }

}