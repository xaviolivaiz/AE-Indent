import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/create_outlet_response_model.dart';
import 'package:ae_indent/src/models/api_models/delete_outlet_response_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart';
import 'package:ae_indent/src/models/api_models/update_outlet_response_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class OutletRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<OutletsDataModel> fetchOutlets(String ownerId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.ownerOutletsEndPoint, <String, String>{'owner_id' : ownerId});
      return response = OutletsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<CreateOutletResponseModel> createOutlet({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.outletsEndPoint, data);
      return response = CreateOutletResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<DeleteOutletResponseModel> deleteOutlet({required String id}) async{

    try{

      dynamic response = await _apiService.getDeleteApiResponse('${ApiUrls.outletsActionEndPoint}/$id/');
      return response = DeleteOutletResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<UpdateOutletResponseModel> updateOutlet(Map<String,dynamic> data) async {

    try{

      dynamic response = await _apiService.getPutFormApiResponse('${ApiUrls.outletsActionEndPoint}/${data["id"]}/', data);
      return response = UpdateOutletResponseModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}