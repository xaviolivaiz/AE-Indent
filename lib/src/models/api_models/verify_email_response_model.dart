class VerifyEmailResponseModel {

  VerifyEmailResponseModel({
    required this.status,
    required this.data,
    required this.message,
  });

  final bool? status;
  final Data? data;
  final String? message;

  factory VerifyEmailResponseModel.fromJson(Map<String, dynamic> json){

    return VerifyEmailResponseModel(
      status: json['status'],
      data: json['data'] == null ? null : Data.fromJson(json['data']),
      message: json['message'],
    );

  }

}

class Data {

  Data({required this.json});

  final Map<String,dynamic> json;

  factory Data.fromJson(Map<String, dynamic> json){

    return Data(
        json: json
    );

  }

}