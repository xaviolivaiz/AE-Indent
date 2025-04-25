import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/outlet_pending_data_model.dart';
import 'package:ae_indent/src/models/api_models/outlet_pending_updated_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_pending_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class OutletPendingRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<OutletPendingUpdatedResponseModel> updateOutletPending({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.salesOutletPendingEndPoint, data);
      return response = OutletPendingUpdatedResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<OutletPendingDataModel> fetchOutletPending(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.salesOutletPendingEndPoint, data);
      return response = OutletPendingDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<OutletsPendingModel> fetchAllOutletPending(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.outletPendingEndPoint, data);
      return response = OutletsPendingModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}