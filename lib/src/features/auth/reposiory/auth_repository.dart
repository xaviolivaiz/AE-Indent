import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/login_response_model.dart';
import 'package:ae_indent/src/res/api_urls.dart';

class AuthRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<LoginResponseModel> login({required String email, required String password}) async{

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.authEndPoint,<String, String>{
        'email' : email,
        'password' : password
      });
      return response = LoginResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

}