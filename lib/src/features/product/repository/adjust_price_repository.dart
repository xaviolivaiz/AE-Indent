import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/adjust_price_response_model.dart';
import 'package:ae_indent/src/models/api_models/adjusted_products_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class AdjustPriceRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<AdjustPriceResponseModel> updatePrice({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.productPriceAdjustmentEndPoint, data);
      return response = AdjustPriceResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<AdjustedProductsModel> fetchAdjustProducts({required String ownerId, required String outlet}) async{

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.productPriceAdjustmentEndPoint, <String, String>{'emp_id' : ownerId, 'outlet_name' : outlet});
      return response = AdjustedProductsModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

}