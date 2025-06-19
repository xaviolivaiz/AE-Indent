import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/counter_employees_model.dart';
import 'package:ae_indent/src/models/api_models/delete_employee_response_model.dart';
import 'package:ae_indent/src/models/api_models/email_user_data_model.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/models/api_models/updated_employee_response_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class EmployeeRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<EmployeeDataModel> fetchEmployees(String ownerId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.ownerEmployeesEndPoint, <String, String>{'owner_id' : ownerId});
      return response = EmployeeDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<EmployeeDataModel> fetchRecentEmployees(String ownerId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.recentEmployeesEndPoint, <String, String>{'owner_id' : ownerId});
      return response = EmployeeDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<DeleteEmployeeResponseModel> deleteEmployee({required String id}) async{

    try{

      dynamic response = await _apiService.getDeleteApiResponse('${ApiUrls.employeeEndPoint}/$id/');
      return response = DeleteEmployeeResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<UpdatedEmployeeResponseModel> updateEmployee({required int id, required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPutFormApiResponse('${ApiUrls.employeeEndPoint}/$id/', data);
      return response = UpdatedEmployeeResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<CounterEmployeesModel> fetchCounterEmployees(String ownerId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.counterEmployeesEndPoint, <String, String>{'owner_id' : ownerId});
      return response = CounterEmployeesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<EmployeeDataModel> fetchCounterSalesEmployees(String email) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.counterSalesEmployeesEndPoint, <String, String>{'email' : email});
      return response = EmployeeDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<EmailUserDataModel> fetchUserDataByEmail(String email) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.userDataByEmailEndPoint, <String, String>{'email' : email});
      return response = EmailUserDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}