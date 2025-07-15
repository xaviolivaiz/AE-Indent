import 'dart:developer';

import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/get_password_model.dart';
import 'package:ae_indent/src/models/api_models/login_response_model.dart';
import 'package:ae_indent/src/models/api_models/registration_response_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/res/data_urls/local_keys.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository{

  final BaseApiService _apiService = NetworkApiService();
  final Box<dynamic> _hiveBox = Hive.box(LocalKeys.userDataBox);

  Future<LoginResponseModel> login({required String email, required String password}) async{

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.authEndPoint,<String, String>{
        'email' : email,
        'password' : password
      });
      return response = LoginResponseModel.fromJson(response);

    }catch(e){

      log(e.toString());

      rethrow;

    }

  }

  Future<RegistrationResponseModel> register(Map<String,dynamic> data) async{

    try{

      dynamic response = await _apiService.getPostFormApiResponse(
          ApiUrls.registerEndPoint, data
      );
      return response = RegistrationResponseModel.fromJson(response);

    }catch(e){

      log(e.toString());
      rethrow;

    }

  }

  Future<bool> saveUser(Map<dynamic,dynamic> data) async{

    try{

      await _hiveBox.put(LocalKeys.authUserDataBox, data);
      return true;

    }catch (e){

      return false;

    }

  }

  Future<UserDataModel> fetchSavedUser() async{

    try{

      final dynamic userData = await _hiveBox.get(LocalKeys.authUserDataBox);
      return UserDataModel.fromJson(userData);

    }catch(e){

      rethrow;

    }

  }

  Future<void> setUserLogged(bool value) async{

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(LocalKeys.isLogged, value);

  }

  Future<bool> getUserLogged() async{

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? logged = prefs.getBool(LocalKeys.isLogged);

    return logged == false || logged == null ? false : true;

  }

  Future<void> deleteUserData() async{

    await _hiveBox.delete(LocalKeys.authUserDataBox);

  }

  Future<GetPasswordModel> getPassword({required String type}) async{

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.getPasswordEndPoint,<String, String>{
        'type' : type
      });
      return response = GetPasswordModel.fromJson(response);

    }catch(e){

      log(e.toString());

      rethrow;

    }

  }

}