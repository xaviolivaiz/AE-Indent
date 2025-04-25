import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/add_sale_response_model.dart';
import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class SalesRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<AddSaleResponseModel> addSale({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.saleProductsEndPoint, data);
      return response = AddSaleResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<SalesFilterModel> fetchSalesFilter(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.salesFilterEndPoint, data);
      return response = SalesFilterModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<SalesOutletDetailModel> salesOutletDetail(String outletName, String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
        ApiUrls.salesOutletsDetailEndPoint, <String, String>{'outlet' : outletName, 'emp_id': empId}
      );
      return response = SalesOutletDetailModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<SalesOutletProductDetailModel> salesOutletProductDetail(Map<String,String> data) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
          ApiUrls.salesOutletProductDetailEndPoint, data
      );
      return response = SalesOutletProductDetailModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<SalesFilterModel> fetchSales(String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(
          ApiUrls.salesEndPoint, <String, String>{'emp_id': empId}
      );
      return response = SalesFilterModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

}