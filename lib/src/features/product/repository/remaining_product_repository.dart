import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class RemainingProductRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<RemainingProductsDataModel> fetchProducts(String date, String shift, String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.ownerLoadBillingProductsEndPoint, <String, String>{
        'date' : date,
        'shift' : shift,
        'emp_id' : empId
      });
      return response = RemainingProductsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}