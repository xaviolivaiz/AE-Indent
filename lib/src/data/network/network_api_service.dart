import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/response.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

class NetworkApiService extends BaseApiService{

  @override
  Future<dynamic> getPostApiResponse(String url, dynamic data) async {

    dynamic responseJSON;

    try{

      final http.Response response = await http.post(Uri.parse(url),
          headers: <String, String>{
            'Accept': 'application/json',
            'content-type':'application/json'
          },
          body: jsonEncode(data)
      ).timeout(const Duration(seconds: 10));

      log(jsonEncode(data));

      responseJSON = _returnResponse(response);

    }on SocketDirection{

      throw FetchDataException('No internet connection');

    }

    return responseJSON;

  }

  @override
  Future<dynamic> getApiResponse(String url) async {

    dynamic responseJSON;

    try{

      final http.Response response = await http.get(Uri.parse(url));
      responseJSON = _returnResponse(response);

    }on SocketDirection{

      throw FetchDataException('No Internet connection');

    }

    return responseJSON;

  }

  @override
  Future<dynamic> getDeleteApiResponse(String url) async {

    dynamic responseJSON;

    try{

      final http.Response response = await http.delete(Uri.parse(url));
      responseJSON = _returnResponse(response);

    }on SocketDirection{

      throw FetchDataException('No Internet connection');

    }

    return responseJSON;

  }

  @override
  Future<dynamic> getPostFormApiResponse(String url, Map<String,dynamic> data) async{

    dynamic responseJSON;

    try{

      final Dio dio = Dio();
      final FormData formData = FormData.fromMap(data);
      final Response<dynamic> response = await dio.post(url, data: formData, options: Options(
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Accept': 'application/json'
          }
      ));

      responseJSON = response.data;

    }on SocketDirection{

      throw FetchDataException('No internet connection');

    }

    return responseJSON;

  }

  @override
  Future<dynamic> getQueryApiResponse(String url, Map<String,String> query) async{

    dynamic responseJSON;

    try{

      final http.Response response = await http.get(Uri.parse(url).replace(queryParameters: query)).timeout(const Duration(seconds: 10));
      responseJSON = _returnResponse(response);

    }on SocketDirection{

      throw FetchDataException('No internet connection');

    }

    return responseJSON;

  }

  @override
  Future<dynamic> getPutFormApiResponse(String url, Map<String,dynamic> data) async{

    dynamic responseJSON;

    try{

      final Dio dio = Dio();
      final FormData formData = FormData.fromMap(data);
      final Response<dynamic> response = await dio.put(url, data: formData, options: Options(
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Accept': 'application/json'
          }
      ));

      responseJSON = response.data;

    }on SocketDirection{

      throw FetchDataException('No internet connection');

    }

    return responseJSON;

  }

  dynamic _returnResponse(http.Response response){

    switch(response.statusCode){

      case 200:
        final dynamic responseJson = jsonDecode(response.body);
        return responseJson;

      case 400:
        throw BadRequestException(response.body.toString());

      case 404:
        throw UnauthorisedException(response.body.toString());

      default:
        log(response.body);
        throw FetchDataException('Error occurs while communicating with the sever with response code : ${response.statusCode}');

    }

  }

}