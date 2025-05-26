import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/purchased_product_detail_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class PurchasedProductRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<PurchasedProductDetailModel> fetchPurchasedProductDetail(String empId, String outlet) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.purchasedProductDetailEndPoint, <String, String>{'emp_id' : empId, 'outlet' : outlet});
      return response = PurchasedProductDetailModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksSalesModel> fetchStockPurchasedProductDetail(String empId, String outlet) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.stocksSalesOutletsDetailEndPoint, <String, String>{'emp_id' : empId, 'outlet' : outlet});
      return response = StocksSalesModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}